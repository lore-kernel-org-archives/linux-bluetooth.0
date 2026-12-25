Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798211769;
	b=SqMtyYTY768mBkpaSapwt4brrVlfP+BBabcaLDcIoxlG50rPKE1vInziFiVpsDCb4/72
	 yxy8D4FPggp+uv/jkX22Do1QJx4NpyrKp+Jg/mkrFusQkkF17OL5BLGZAEtGLKR057yXj
	 c/1mpHS53IPCb4HdF7U+p72nhUk5NBg0vamW3VfUVlWNumPy+f//MR+IYxMD/MTJET4lf
	 ReapRGK3kohqGI7C6UZwdNXoV9vcb5prWL9Ua8/Ir2cKP1/5gbEB8bmCTUGpZOLglZiBE
	 spEtNkMqbc3smMZZTqpOCCz1ATX8PqLlOm3m7EfG+9+mCywtMPhU12f8Efo9bQBbbeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
	b=IsEbRHyWvrYekAbuBIBMwT4b4W4pnWAmqkjB5ZVZvy2u/04OwlzxL61jgq6DpQFDl3vX
	 wJf2g+J3ARl2qJg95R+NTJfGGDl9pvaPnyVqfxXd6jeS8kyaj1LzMz4ORmtk91zerFxH6
	 yhCwmCPOnQTV1C5u3fVePlAWnCQksSgzA6c7pyeHrtWLHiY5vk3/xe0DySRRnM3h6mmKS
	 vDux2VEbz6rfGonTXGG9EkczbjiA1VMPoM2tHJyMaHf4HN6UNb2fXUxDex332lL47k/lE
	 omj5KziN1tMe2JXGXEZ4URhznQuyurJxgYDtvbqJq19vNX0TrdTx0MJLHQx6lHZL/Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S6xf6nYm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OshEkK4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62622606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62622606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S6xf6nYm;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OshEkK4O
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCBb1p499540
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=; b=S6xf6nYmpCrS8+dg
	QLE4yGt5S6cb34Cv+//VxHUpEnM+cZwfxN1gD4Qc/WaWDyoF48xu/LfuD1dUXKjI
	WsxNQBL9MoRnQCoPkG0Dg8P+DthJsCoU4D1zHJTf5pCfgmO/ZH3H19m22fptqcJU
	wsenNQr6qbFl3grN8R82ExieYrsOx+rLwxVFJWNFI4x/uA3RXYJqIMyThh7UvsSh
	wC5wZd91mwsqMV0iJNesd7now06um871xyYRGm4nATFPE7VQ5Eyk8ELFWyx9ldoX
	ZHI1RoFE3UEIMF4cmFx/ug32Xf6yXhvsJmSjhXyz2IwxmvrkwlJpsXV0L2qElpI2
	gsldkw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86bacwq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aac41160eso8637112eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 07:16:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798211768; cv=none;
        d=google.com; s=arc-20260327;
        b=MnegzWC0CM54/5l1tjSkm9KDSc+xHD30fOsiO65PdKSo2rdg7zjcCrx1nnhgHz+9iI
         an4xWO1GytSCx8TMD9wHd1SCF7TyuqcGw3DZbpS149HJGbey/2edEKp8haoecvIvNRsE
         yBNDaxz8MOHFWN/I/A45oW15NZpCl1oEetgh6CtRmd7y2Vap/8+s8Ln0sYBSvbQqSN6x
         bbngBUcCejyyZaw00/7gUFvdo1kez3wybS/vvwIv3H8jn7hMKA1rWH1XZSgsMmV1qsw8
         FpkZntgFUMO8BZBO3uLaJeJPLw8dmabpm3cStSQfAnve+VVCyTJOoMaHEwnD0aSISTKA
         JtDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        fh=Wa4nFNl3v2XfdgSY9IATT8DAwpT8IDTtdFTDh1SjFX4=;
        b=fBSt7/uPMyMnWbhTanDgGTXKZukPwsfU3Y8sdrtL/b9vKG/vVs102J1PTrInIfVb7X
         oCtuB9YBCLgWPSVLY4eN32Ej+NEpSnotZwgsziWiM7Z0d90V4UaYvi953NKkrliZETPd
         ar0vZtXIXoOYfO3BFj6wxV8SgH3O3ZoHwY/sYRAW0w2q06N8616UtPHb55bV1+ZCI3Ij
         XZ2uXsdhyw6AcQf4RSnJScHj1ZhtrzWDZ4gM0K3KOAHiwRLPuXja+hT/V7OLsCaKQrmr
         VsR/iQX5my68qerpPw/PntSuGMg1HvPKWWvTB/FH6NuzxYRr8YCS5967Q0MnxgZMpfEc
         f4Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211768; x=1798816568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        b=OshEkK4OwD+OKRdIpeiPBCaO60fUcVpvYXC1W3yNcaIMlTIQGBenGGBNOgHPZH/XPp
         Z403hk+57kPsXV9wc392/ndk8Qu9dLsDDBKbQOBuKuFtP/tekxr8vuhY396K4ZREqECn
         RESKmH7zlP32PN2iK/ICfevpwITUO3iTTxc+nfUXedZq1gLe5kiVJb/4vuV7pYLDy4bL
         JcUIHrfFA5Ci85pqqP6ziNHDJc/JGPUVN9+g0ogsLlI32TNF1u8eM5oi2sVMXjvLMOTt
         GBOn8X4mDrP9C+cj749As5c1MrHMD5BJCSZeQCFDZ2X8PNMV5jvFcs5bMDFKmbwbO6TU
         bZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211768; x=1798816568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        b=UJlO4rU8PZ4kgM+5plWiui8FUvgTMDzOHWrIwo1GSN6uWEHNLxlO3PzY8LGc2H3jFC
         f8jNjPAvDWEB9C6z2vMN60tKQdRxOI0HSqola4k/ur0WO8/fPeuSIUbiGEkq0PFxNDm3
         NM0MANSq4OPobfN105cU9z/u4GFec4U5CRaaXnnjz05a2kL6LQU1B/XxqKqBe/DpxIjZ
         f4k3kCZ13jsNs7calhSeuGAN/1y5U1WyQMo5JQkcXJDe2qVyWNyp0R4FYHQ8QXH/TkXt
         dDMic55fYZebgYwkcne6Mntd9Jf1ue9CyCYTG1vPugwuGfwuNi4XiLmYYjRtgYRum6o9
         6WzQ==
X-Forwarded-Encrypted: i=1; AL+hErFoxHa9/wK7huEDGgbuuQt6RMA1gY6PxvzvD/QPgiS9qGMvpu3oci56R2RMEoDdew9PqbCnXCMN19WG07IDuGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPZp4pquvNlXhDE/EPDPVtFscii60dHav2ukv8yVSqjirm8zZe
	FgAid7fIHT2KAGUzihwTqhS3fnIr/dPmoKQPSpmnPnQxc2Hy3zdrfYKz1jIbRU87zPsrwu/O+X8
	L+GCEMN7vSpgI4y8au/uQOB4KpuJassC4ityb2DE228RH9VCdeGfJ36Zvhx5EQNTvrBbwQXPHKo
	vR+WJ1fnfRxM/58QbN4c1pdGV32D4+d4h0kVMJNsSG2sm7jQ==
X-Gm-Gg: AZFdTZdEgDehvJb+J1J0j/xt6ldXRAgor108X9Mm1NKNQ3IknDIbe0BdQPBC1gAGDUe
	zLb1N5SZVjYmW0XGXWxnpGPh2UJJVQlAaZXT0tqjYGM9Bt117VtJYAWivkrSUPFePJTPPDxn+g6
	L6EVfYbvpOqb/UFseKV1ylkrzqeiLLHTOh5edekSE73iAdOakJj80z81rvdo5KLI90TQ==
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr18406242eec.9.1798211767826;
        Fri, 25 Dec 2026 07:16:07 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id
 5a478bee46e88-38b182068a6mr18406204eec.9.1798211767269; Fri, 25 Dec 2026
 07:16:07 -0800 (PST)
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
 <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com> <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
In-Reply-To: <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:15:56 +0800
X-Gm-Features: Aa3M54oLacqnuHVCfcYblGbys9f1caGWui-zbxG2UMqjGo0iM0c9yuH7nWfQ3P4
Message-ID: <CABEgwVO6TZPUmcs3z=qQjWn8rjjfkMvy0QHFf+9ox+G2mya=-Q@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] Bluetooth: qca: add QCA6595 support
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXxMtunf/hLlHh
 cRLK8ZDWENoSzR/ATE5zVFs+vzXaV+3jnkofH3spwPLH88D17VBTpHrSKdRHnEZpHToBdEoTrbR
 OdAzmT7krvHpRedX9K2pt/X0GPeI09c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX+CseBReEIYrT
 8A1h8SPMS77WVNpo9pH3wY60uK6MR16VMHN8alwLr2Rgl6HkD711AOmc6V1Q5FQ9wLr+BwgCLzK
 TFaIRe0W7M32VrYygquGndxn0yBNEXPB3TdSdwovoS5kzyLOmkWH/AEhTwO84fQodlKIqSWWNbk
 1sCfCNcunrOc9Vau6qV2rmTrfgqf0YgY6aOndaZKe4vCuoxal6KHZ4Hq6CrVknT6tuTtAPwrKE4
 L78/zrRKmbGId/KtAjneem7hMVnrnvQCejxxsKdt2FT1vQ4HglXhBEtGxRcsq3x3ARQX34okRul
 OHXChp93xhxDEG0Wf5us/Ol4/s/pQXXvYrt42T8QFd0az2lOYL8yJmPfBfRTQmLdwV8xYcXi4UK
 +aEwDTVIu2S/ifPM7NIuMz01Ho23oG5JYCTghscOctiEPP6dp8wqtniBi7tY50XTLLvzr1XzpH4
 0g8j3mrPRABwwDCVplQ==
X-Proofpoint-ORIG-GUID: 5VKzIHkqHzZoVI1rYqSogrcXYLzFPB4G
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e88b8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=8Z8VypbD5iNTPSuifuYA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 5VKzIHkqHzZoVI1rYqSogrcXYLzFPB4G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Hi Krzysztof,

Apologies =E2=80=94 my v4 reply explaining this was accidentally sent only =
to
sashiko-reviews and missed linux-bluetooth, so the explanation never
reached you.

QCA6595 intentionally omits qca_disable_soc_logging(). Its diagnostic
logging is configured by NVM, not by an explicit HCI command from the
driver, so this call does not apply to QCA6595.

v6 adds an explicit no-op case to make this self-documenting:

    case QCA_QCA6595:
        /* Logging configured by NVM, not by an explicit HCI command
from the driver */
        break;


Best regards,
Junlin


On Fri, Dec 25, 2026 at 4:25=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Dec 25, 2026 at 10:09:40AM +0800, Junlin Zhang wrote:
> > Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
> > QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
> > factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.
> >
> > The firmware uses the "gn" prefix: gnbtfw for the patch binary and
> > gnnv for the NVM configuration. The chip advertises wideband speech
> > and valid LE states capabilities.
> >
> > Also fix a whitespace error in qca_power_off().
> >
> > Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> Same comments as v4, v3 and maybe more...
>
> Best regards,
> Krzysztof
>
