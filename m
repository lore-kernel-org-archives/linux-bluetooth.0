Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798209775;
	b=hBMrF1Io6Fr/1q9zqkE+nUHurs78hwUXv/iGpTj/RunkgxbBw0XsoQKs+x/Fq+SaefHS
	 MrR6P8LP+WmI1HZ03uPTsLUzG+5JIyfO8etcfzEeA94Rb6SNr9rZ71vqaMYVcQbjkXHCe
	 76NvMz0ZA610jZzjFfDAQPNyQIbjWAIj3SJJiieL/MfHY+mHYWOIW7kqebZx+iOA8JhOm
	 2oDcs3sHlzwW6BUuLdA1f/2/bFUVtjINp4JcpERTy3R/o5DX/Xjx0xCsoX44CUuke/4Cg
	 SNpLaUb5PkAYheeeZoI+JBYz5vSn1f8W+jjkzpkziPzga7dOzogjDPQ15apTL1WQVyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
	b=ybQgSXSv++cunJzgeci/PJMZ36n8Wb5Uhsz+Gt7LXHJrJKwJQYIZGDekYL5+9MxWGcbB
	 /bVojXB5IX16Ifzm9QfiBjGumdZIUY+YdXqssVtxYFEJP04FV5qqrRp4+i1SMq2iAI1XD
	 rNvcquU3a0bl0mxGmmqfaVlScYce9sOQQRvRIIz3sm9OsXHVladTxptRYu3R6K7O1+l/l
	 SXWMG2rWiUcEInYnB3TBRzzuft+9gISyUyZk/BkSv3r1umjlpHqLfTddIQDCmK7egk4+B
	 pReR/jdclV8ieXINd1h1oSRf3gIewXnVE1G28EG7VWN2moGRAOMfoiUlNOYxF+LNAXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsUlDzq0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VN0kH19g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707D2606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 14:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsUlDzq0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VN0kH19g
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCArX62535385
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 14:42:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=; b=WsUlDzq0bocEbHC1
	iLaKDg2AZ4rt2WG4pMXTkwNhttcY53Fjx3Oct2TTOXgeint3r1bixN6ikWK5l7cA
	W1cSaD/fPVPoORhV7T5Oq8531rUMnJbvtuywseakV7uNL7T0dyMDeqxj+kCYiRUV
	ge83n+RwZ8NOyUrW4iXG8emYwJluXNe/UWJfay3jhFe7vHWteoJAlZv4Cikh9G3u
	HvCScYMhi5cd7ZpC0N0B8N423Rn8vTChd8Ofcz1XvIwqlhI5CBzs6dum0vZFUse7
	y42/mm8tuuhkibnpbbwXgiL2bS37bJmFwaJGCMVBT3gBAlgSKHMMGJ3d9Kz0w/4v
	m9fmag==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992t59f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 14:42:54 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9d455ee4so8212732eec.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 06:42:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798209774; cv=none;
        d=google.com; s=arc-20260327;
        b=kyj9QoYwzZImwCXFkObGcZN1WE3wJ7FRfurMT4N8wFMM1jG48iB19a/Ic8G+59rreR
         g9f9bwwbnycQfL2Q20oEh9tuvrhGt3KuODuK6uPRUTL7VjL4sCD9EwkVlUsIwk+t/GMo
         43hcIP7Hn6JX2mF1tkF68ScdXnqS5CZReLThAyvc5OiubaemJfvJu36t0OhW7EeXVxMa
         f4Qh8xTXakuavbVkHYK7tTEQX9amYVgjMARVBgSIhR6HJmVoZkhmRvDj+JOpVrjBBGxP
         KEj/ltQx8Yp92+cLG0goiGfU+1ZR1BQH5Me5B3Y87gG5t5F9QQHCAe5oI6z6zlMs3eiu
         yhsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        fh=ltx7j7ya6am37v/cix7ddnPxkdbG5p/5noHE6aLz5sU=;
        b=iL7FSNUXikXJg64/xvkcD03oe8lP4CZAkBXAnQVHhd5uyS9Ixq7s5wQ/9XLCRTNxbC
         xfC7bSFj2r2qUYEykCwWVZe326fyVa86atifx1srg/7enkWnvXSLh/r0hsjvhnSrpbr6
         HzNH65uTrgINK2m5N+2ZSd45LdlXTIg/uiOAF7MXEkA5bjcUTvBGfHrQYgBIkL6AQcGJ
         losPcVSrQDR3n2XvzQw9v1WW6JZE+GrBB5c3QYBDiQCMnSkbu/0eaI2pVLG6YEmXwGjr
         r9EpGZwJliwhwb/fkj9O0eosOKOlQMEydr8PxJG8yFPtTFb4Tz1d477Qj3JNEFmggTtt
         YE1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798209774; x=1798814574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        b=VN0kH19gTwPpSrCcweyU/VY3vu3lp2zpT4UNyKeUxkVQW7eSLCDlktjwAXOboRaIXc
         TUdKMlUqEu27Z3vucyJdKYEdZkyI9HgDI+mBjv1exwPesF3Y4K/I0fHDPsbmq9wh08nI
         V4m4A/xI4n+ysrd9WvPyEaNu6cXvqHeKF0I/T5pFmzEbmd5EGrJYLCLd9F89LShzZgdr
         Cnaq06jm9IPF1R4+hilAvzyUpK4FjcCtB6HWI2KWuy0uKO7xNIj25LQwphfGiwdkJ5V1
         so90TIhmmRGjioj6UJc4zsckQBb5ISBWy+BriCV44xWZozebRAjGP/DXXi+5v6A8nuKy
         lgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209774; x=1798814574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        b=jXagR8C5DD2+aUjdPwSAygqSgF2NRHdGiGdDalZZPyanhNwNMcGNPn09FW1QhJ/DMl
         hFhvdO/9FEw1pWqeE5dkDZd8x6dZU0QC2BpSbna4W9DL/vKSmJRXjF5bOVNRoC+7MhvR
         PVBP33RrRirVi0lWBdCihKQpRGpthue6QXKovd+wgcJt0+eQ4QlXyTEg+1M8Dc4tzH2i
         rsL1IhY7Y7hNYIFAGEl2TOXdyeivUWrzncl5UMisC9RsGujpmBrkprskCXBoBUfA1qq6
         m8hVWABZkd3mYqzzPdrZ3Ld4BLoCOaAc41cDM8oSTB0lDHkA3F/9sLRHwXJmSL5SCWCh
         2pDg==
X-Forwarded-Encrypted: i=1; AL+hErGWpHSTL0FyfyvID38DKz76Xo7/E7d6ccONdySxUURUp2k8sAFMI6S6rytvV2DSsBE8HRicyrjTS2TINs79qRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY6PvBf0oNxS0vcPh6sA2Ot+KK41jJVgANMmLUcAxdiQ+3gAzh
	TfaX3qxu1j/s3TGHI2UuxqcDBX+S32djS2v2jvPZK5aefngU2LWw4K7VNAN2KP6sPYJvb5y265Z
	9byGyklaNHsTuOxT55Qcn1/PVCNZfjrVr0sWMvg82KquXXL5DN8sURrtQG7am000qg/4AK6TdF7
	lPTWFph/3Aa2xMsXhqTFrdsAq6mlLnLeqTbTHtu1+gZxj6FPF/NjFe9ODIR9c=
X-Gm-Gg: AZFdTZc0D+31boue1v4QugEbNQV4k3cKkPrzTy5jOyq6uEw0ozZuy6C0HCS4KTKB82W
	BtcG6+Txp9MRKE2+Xwdz1iDvqcRdWBSwg8/HKwp1kqyMum7QJQSSfG/Gu7bvYInTvgzeydbJ4bW
	3dz51S2EeP14hS6YcyuY6OsNZFm+W+/FQJFztvpdYPvreQn0eSPSarzjNNj0s/6IoIpA==
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38b1fc8a16emr21426081eec.22.1798209773968;
        Fri, 25 Dec 2026 06:42:53 -0800 (PST)
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id
 5a478bee46e88-38b1fc8a16emr21426029eec.22.1798209773314; Fri, 25 Dec 2026
 06:42:53 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
 <20261225-sweet-therapeutic-dove-2edac7@quoll> <d4f52cf8-a597-4630-9e85-6027e1cf604f@kernel.org>
In-Reply-To: <d4f52cf8-a597-4630-9e85-6027e1cf604f@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 22:42:41 +0800
X-Gm-Features: Aa3M54oh6F50X8Qy_voS8PRJg07ZXQHY415nTyaXCBnx3gbjc6jG2qgJ9VPLrnw
Message-ID: <CABEgwVNGHVHhXpj-23ia6pE+613EsoP7duiFp3dOpok_yoOwLQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Xk4amUAUzzhlH-ZFi5BoyWwPUajRorfF
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e80ee cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=bFpduCsOeZ74tSISwroA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA1OCBTYWx0ZWRfXx/ZeFbAWxYRI
 XUOXGzCSkUefd0JIBcTPnQe8yKBAADH5KLxDkVgYygi4P34rkrDISQi9gvQI58wk7+kXJ1H9wEd
 ZI5exK7t5EFSnOPoCt7WKCfEjqxbUHw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA1OCBTYWx0ZWRfX/4f0dNbsIutx
 ANM7Q+yGtPUUISLnbM6OnawVqzb80dkiCROJU2cINZ2YfzLFjYzgZwqwkFoCfckRzZE44rSwe1/
 gv1lXa1BezORTOczbRgSFfapt4MrYQBnjpXNDlc8lFgM4H1Tl7t00B8ZVELxzp/L+ZlO99oH8cR
 OTk93AeoqmzpELxZ2dYqi9A/K+cREnjgEIYn/yDFlDs/gsQzFzx3U51/N29j3JUjYNEaWBCPKHn
 NQZFfdmVrKQY3ICSeyZIPSINX5ajfgiVBDEEyZZ4CkHq7HIu4AfJunWI06IkRGH932n80/yHo9h
 APUYLRIY+H8i+s7n6a6wqAUFOO1dtodhLwL9yP/rxxZrSY96oM1UwDtk5SEZsWJuNVn4sdzb/Pr
 Chi8+8emFkywCdNi2tM4r3zZ5J0GJYEnF+DvPtnATlMwG1zPdcdASSLIRzYj5NsqcZi/TEP9NOc
 iRQ+PHA5gMSrB6iCdDw==
X-Proofpoint-GUID: Xk4amUAUzzhlH-ZFi5BoyWwPUajRorfF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250058

Hi Krzysztof,

You are right, and I apologize for not addressing this earlier.
I misread the review comment as flagging missing regulator entries,
rather than asking for a hardware explanation in the description.

The QCA6595 is an M.2 Key-E module that draws power from the M.2 Key-E
connector and contains all necessary voltage regulators on-board. No
host-controlled regulators or enable GPIOs are involved.

The description in v6 has been updated to reflect this:

    "The module draws power from the M.2 Key-E connector and contains
    all necessary voltage regulators on-board, requiring no regulator
    supplies or enable GPIOs in the Device Tree."

Sorry for the noise across multiple versions.


Best regards,
Junlin


On Fri, Dec 25, 2026 at 4:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On 25/12/2026 09:22, Krzysztof Kozlowski wrote:
> > On Fri, Dec 25, 2026 at 10:09:39AM +0800, Junlin Zhang wrote:
> >> Add device tree binding documentation for the Qualcomm QCA6595
> >> (Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
> >> controller in M.2 Key-E form factor. When the PCIe device
> >> (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
> >> automatically creates a serdev child node; no regulator supplies
> >> or enable GPIOs are needed in the Device Tree.
> >
> > Why? Device takes power from thin air?
>
> Not mentioning that you GOT already this comment from Sashiko at v2.
> Again at v3, then v4 and v5.
>
> So you will get it now, next time at v6, v7 and every version you send,
> if you keep sending the same.
>
> Best regards,
> Krzysztof
