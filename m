Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561804;
	b=3B/wVi1gjYsLKuVESurnnAuR+sX/sI88dy/PGj1JNWUS/aLnujoBJ21IDONvTHy3DNo3
	 haViN5a8z7xGLE7LkZEOeLY4FRvsVpqByjXSlfiwbSybyZvztstgXXzFVmVn/k7nbbSHz
	 3z2W4YEKftLqmDVQaM4EiN0Px9xUYgEei8a5p0u25YH6ysnpIio2seN0AEJ1ga1R6XTrR
	 X8SYUO7lKgV9ycbxmX2YDckVVx1KxEHDmu9UMFmQ3GiWu7HvrZCzcR4NWTZXLUcBWHFIg
	 4qYBeqwmSOgmsxx4kUFvlasZiEM9UMn/pe9iPZKg8R8U5PceEWjZbq04DUHWglXbIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P/0Qe11JmZoFw6QjNti1FyMaeV0mY92Y91gQ6E4DjFI=;
	b=FF4e8s0FUw5PvoYm1qKHiqYJ7sGZS5HRNlP9RXjImv+byus4OY4kMf1Ittbr8wSnL6Yq
	 8vPqbTv7/gvkoG+Lgz0kvFhsIQxJmDLCVgkXYi6Z9IUN0W/6HbYClyANmPOofpA/refGs
	 sRrr8tyXP9NzcqCy+V12iJwdsrh7Nc1J16QALrgWR/PBi3bUdPOD/MFCr3TuwBV6NSUAl
	 KEUyzgeqdHwXK5Ultx2fegEKLbvHMar4ojQ6GA8lD6dDrNs/09BvKgabaTe4SOtplYRWj
	 M34A+zb7uXOUNoNFTJiHbnDZLPkr83gdxaWk8wj7vftm8EcYpR7jZZ12hgl4ld5pRww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMRGnPrA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N34D1P32;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA76E606A332
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA76E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMRGnPrA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N34D1P32
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu5cM981565
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/0Qe11JmZoFw6QjNti1FyMaeV0mY92Y91gQ6E4DjFI=; b=TMRGnPrAQFjVAiB/
	yP+9zBUUmdVYc5tewAnFO2iVZyfDa26iqPUeAP9g6859c/ISVLyBr6quDVo2Hfqo
	mD9aQ3JWfag3ZquV8v0eoFVufluWNcrLhsnQBitKFhAdxGINmsnL6phS2mhw/3ux
	TZSVgPsdkYmxvo/uRciuqggHgfXMwz+vyP60GJTAMZLGud+nyGF98ixH09oSLx6H
	4Y3kE73yOfZfJy9FNyoN7sDjizPuOkguRcijuEKxVvSKUtDRCmUVgdwhxZJ4cTJc
	+koBXEN7a423ETIC1CdNQAt0CX7LURneD6hEQaVj92FV+LXswbLq62rca2tq9ZaF
	SXKcSA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9en1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:22 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b59d18002aso17266c88.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797561802; x=1798166602; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/0Qe11JmZoFw6QjNti1FyMaeV0mY92Y91gQ6E4DjFI=;
        b=N34D1P32o5PwAeNC2auPWK8QCsfYp30Ao2UDdg5IEt4wj7jxzkT0+CTSE2EPuCKDvi
         3874IDVxZ9A0k2zpfFIUpVIFZ0j2J9WJknWcDMFJOesDWFtE/75MQzK21KQoKEbzrBua
         CJHk/hzs2MWCvpn0YtWB2JksW9QO3g1bMeb2xMGtRGs0fspKhvVrjy4VEYnDfZ0swpX+
         loc+YmEPMMlw5cSuVbEHVm1NaVFcHtMd3Ob3L6bbuxzgSZltHZmzdsKAYTU9DqncrCpX
         DwSyCn0GFPJpokrOEZy+YlwUBBr8dVIoS2i2unMQbQOgOQYfI8ZyRUQMP0p6nnXiB3PL
         NlHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561802; x=1798166602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/0Qe11JmZoFw6QjNti1FyMaeV0mY92Y91gQ6E4DjFI=;
        b=CPfg5a0IKG2Tn6ePxAtFz1uXsH3kn4u0DFaAgZtutItlK7WC8LBBt6vKr9VeawzhlN
         bnlMeZM60LkHxnS8pwdBFgqouA/weasiPzkp4XkFH+VHTAcXeFA2Go5aJa/ya+0W4Zx4
         W0BtzcNgRXK3b2PnsuZd6iA1zTi+0/1qdU+ESWF02srv5IfIZs/7M5C4gBf9H4ZG6nEV
         GAcOqCwXG4+9I5OwkYyu21XEHNWzRwuWejasHdGsmLqEHz8x08vTCedPpDm9b3cFWqQC
         aOtqnohDbghFeIfxRzS1ijI9MVGE1UJGKBwiECTuu3+G2+PKYa1I3TcptZ9NDKh7XVm+
         bnaA==
X-Gm-Message-State: AB4q+uF+5YYH7yxLK6RLiBSRnKf9iORTPenZQFBaIdHfrzbyuC24Ksm/
	nkAyySbG2RGtf3/5/wwlO4R+WYvfKyzW+yBtAwWyRKkJfxcCvK4R315BQ8fosym84vyrWlv5t9Y
	bMDhMKJCeuUM5f+9qRIAuLqitW3OZXapZDB0S2FCSYOKFIHEECWj+5NA7fomzK0IQfUDdmOhAxj
	EQWA0=
X-Gm-Gg: AZFdTZfDRniGZpjQPvmBdKrWAm7kvRk6Sd3znIem7T/oB1kmX4mJ8MIwdoA/egDsgVp
	wjivlNFHU9kY5Sl1Y4/xmEBHvtLFnZ7rR9sVCj1bdX+IS3yTC9qEVcF0k91sUv+cMLQRgBQU2Ht
	QmEDO5LsWyK85WmuzuWSvpXZp6HNtBHNP7L6knNAq3jd0xOTD1PrH7OsFhGRi7cKrAz9adVLg3c
	WH5qK6u/FbM2+VL00OWocyTUDvoxZUw67hRzzK9WnAinXxSQkPOYomIf3ifltK08PI02Rt8QgCF
	0DsKqfskZaZxMr/APJ0ASGnzlnH6CFv38Q53XbGg4Fy0+u6BdRosV0bMwvXiNDNWXv2+sBXvQit
	olIPAkCk39QDCwydK9L46cAWBm8RBEES4R/qR38zdYGi//gZdmFWsoBBf4+RetIGb4EzlYJw6Dn
	CkAqFyjw3y46bFRcEvzU3NIiqnCx9sAw==
X-Received: by 2002:a05:7022:b191:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1bc083258f5mr4907184c88.2.1797561801554;
        Thu, 17 Dec 2026 18:43:21 -0800 (PST)
X-Received: by 2002:a05:7022:b191:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1bc083258f5mr4907155c88.2.1797561800922;
        Thu, 17 Dec 2026 18:43:20 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm21637543c88.6.2026.12.17.18.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:43:20 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:43:18 -0800
Subject: [PATCH bluez v4 2/2] tools/test-runner: Fix argument requirement
 of --emulator
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-tr_vs-v4-2-b0d2fa9a6dc7@oss.qualcomm.com>
References: <20261217-tr_vs-v4-0-b0d2fa9a6dc7@oss.qualcomm.com>
In-Reply-To: <20261217-tr_vs-v4-0-b0d2fa9a6dc7@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b249dca cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=U6VwtNmsAwkK1a1i9G8A:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfXw7TpWcQ6cOQ+
 CTqLtf67CR8IxsPjP743Fq4+y9ygHUwlpi/K9CoJrb5y4oKeqVTahI/KKWcOmpLyvJwVpM0maU5
 qm41d2DlsKO5GWfOt/ZwWtaKKwAOHoU=
X-Proofpoint-GUID: QTCrVZWvj00T_Hb6wtrmokmSRULKq7-K
X-Proofpoint-ORIG-GUID: QTCrVZWvj00T_Hb6wtrmokmSRULKq7-K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfXwyPMsVVExQYD
 sNGmQOTOo+6lYoRqZ0v9cowN1cSHsTPCP37JJgOjn6CrXQCRQZuzxzjWQDA1+f3x7+dnEuISNph
 QA7Na/hyeneXkLnEQ5KiLLe/2+8oGhO1tOIO9N+n3YDjTqidBC5NnZf5vHYv1Eq1OfRRQ6ENF2V
 FUfSQDplCRwcFhTew/YoAyI7T0je67pVoYCjbMd4b8jjEi7Up15WCcSoeT6Cd6NbKWH4dlrPix5
 +QUViLggKUYkXbmLu+uJKlPtfdbQnZhDSTePAFxYRNWMk34NT6O4TBTF5Q+Wzr2PwbZnHAJ94PC
 oq1SKAEDSZM/UQyGrxLfzvbr94HwUiBwJeZSnFgI+ay+D2ojswr2Fs45q1WG3HL3AnkP0mp3Sh3
 Hz/VyoZ0bpxlzN1f0/VRC1YHzqjAE9k4NHW8wl32NQZisDQ3e+SeWkx/nAOpdGTy/pEmTLMB0ra
 rOL5O2k5ooJORXUe4xg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180010

--emulator should take an optional argument as its short form -l
does, but it is declared with no_argument, which causes the
following error:

  $ tools/test-runner --emulator=2 -k /path/to/bzImage -- /bin/bash
  tools/test-runner: option '--emulator' doesn't allow an argument

Fix by declaring --emulator with optional_argument.

Fixes: 850003734a74 ("test-runner: Add option to start emulator")
Assisted-by: Claude:claude-opus-5-5
---
 tools/test-runner.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/test-runner.c b/tools/test-runner.c
index 0fe5828cd461..8221b537c56f 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -2341,17 +2341,17 @@ static void usage(void)
 
 static const struct option main_options[] = {
 	{ "all",     no_argument,       NULL, 'a' },
 	{ "auto",    no_argument,       NULL, 'a' },
 	{ "dbus",    no_argument,       NULL, 'b' },
 	{ "dbus-session", no_argument,  NULL, 's' },
 	{ "unix",    optional_argument, NULL, 'u' },
 	{ "daemon",  optional_argument, NULL, 'd' },
-	{ "emulator", no_argument,      NULL, 'l' },
+	{ "emulator", optional_argument, NULL, 'l' },
 	{ "monitor", no_argument,       NULL, 'm' },
 	{ "qemu",    required_argument, NULL, 'q' },
 	{ "qemu-host-cpu", no_argument, NULL, 'H' },
 	{ "kernel",  required_argument, NULL, 'k' },
 	{ "audio",   optional_argument, NULL, 'A' },
 	{ "usb",     required_argument, NULL, 'U' },
 	{ "pcie",    required_argument, NULL, 'P' },
 	{ "option",  required_argument, NULL, 'o' },

-- 
2.34.1

