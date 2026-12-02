Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192064;
	b=k3LTZrbMsLYkPtEkXnm1+AbecNMIKn/8kP9taqf8VwK/cwiHU71SXKHCaodkUZy3BV1b
	 yFDuwH7i/Vgvu2lXR7/BR/A2XkSrw3pBiDWn0FO90ezUF0YVfqg/lvdyb+b9QfmarV6/n
	 ky1r0qRNT4RYCEpSsJvD/Ujo6nT0vAFemICFsEVuKpSFdOSW8tjmvG829JbGXQ5V0xs4y
	 yiclV6THN/Z6ug+FQFMZtCJhNhdDbcHnmofmGwX6V20lLtdc3nhBkuY+8DWm5dZovodc7
	 6f+Gz8U9CVs4FIM7LXdlitFoFPOappJvfFY/wPKBVgETpEirojpieQnXPaM4hKdfkUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
	b=rU50N5WJZnWtQO+b/CJl5G7ESkzm522J/LqaMjDNscNbqrDSWcfRO7vQnDsq1rLgLIOe
	 FKfdHCQjZb1HMo0C0egHFCffHPNtmav9zO6J2rekFTPqg/4OCHjSJkgsLXI0BsB9y8jaA
	 Kbiyf2MEmTj3nmcASaQQw8VzM2p5ake4l0/td0wft9cwkzSQOxPfNAtg3tIit6/uRy+52
	 M5wb3ooxvCjtI8BQSnZ98htj5gEq7JWJCf2TE2xMLZFF9YGZQvV98GFea8XHlCKJTxOyl
	 uBv35gnZ+cG13mdB6meEIv2h97dmvo0cKywLpTLQTnrN76Rfwors4B5q6dQ+DkyF2xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D20606A336
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 06:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D20606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uNB2142398
	for <linux-bluetooth@vger.kernel.org>; Wed, 2 Dec 2026 06:14:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=; b=pGg6wu+l0Uy1xej+
	UlQOySGEAbe6PSI2a38E4hENVM9I3PAsjCGkDiqBn9pU4mn5xPMhqtTD+y5S3n82
	Maboy6ScbH15dKXzpZ/ATEyzsC6iie7e07HEYrlRibxKe+3rLvASwtypcUEOPl7D
	Ui/rAoXXpspyvg/vzkVVKDtN/M6wEPi4ZPBZJUO/N8GwE2Y73/pzX5EACeCNr66+
	OJmOpRh+xI8vz3mc2SZHLBJByjBF9mqN+Xg2dPGiQ5WfmIetg10LlgEs3CfWOyvN
	CI+ul5gXOIigxUYToc+EXDV3lYwtvH3NEckcymy/A0jhNKOXeo7fbdUxnRsVCXPR
	2/bWRQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm21et-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 06:14:23 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3847a8f4e77so1707028eec.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 22:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192062; x=1796796862; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=Xdo8Q3FQ7UG8VShEXRjSumxVowJsKI1vzrQJxE0IKEqYl2PxVxForeCPY/gJDDqGp5
         a750m15PjTzFF9iB8nIyMez0q4kud8a3AT/dcftN+LxDNopIxXOsKuKS3Wa12zR0xWMN
         9/Mdtg/jrqFcJoZATZBhbZR4W9EcrzFihX/EP2NXV0rPM/pBPiSDg29MTvLEjviua3pT
         BS73XfEt2bHP9EwsjSu/P1FN+I0h6vg8ZZIE8+7kBLf3Ev+I0eZjL645JbF+qR1viZ5x
         srNqz4p9aXaoXRCeibda5tZUt5sbWbqXJUtePmgUQ8xWjbSEtkbR2RT9vFw9Mw1JGZfg
         lbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192062; x=1796796862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=V2vAZWA/34ae7RhsClv+gciGebRCZa0BoopAVn6fVArJvm57hbdpnag9c9vE/YFxCD
         aRGDrXP12T+X/LaovWLz054C5ba3u09kHliqwsxu3G5qUulaTx+WdjHEGzxFCjDOBEtN
         elC7qkjcpm3+xaWOd1aJS0B1AW+Bv29mtMT/Pnpim5rJW/m8eURGTBgSHybygtzrRjzn
         TtYrUSr+ubIczfQOyk+gwjNqy5ABGhIiux2pnaCHSAsv1l1sUP6GZhBbYG/ltcHtRP1F
         QEL3y43ecMEynti1D2VYFySaoJeJPppUd9hbRwUTzLfr+PT6+glnM6UtLExDWaAlQu80
         fLiw==
X-Forwarded-Encrypted: i=1; AL+hErFpeLGXzHWsrn5NxeLsDVgYL3tr0xOtpSfV93S7BbVu1+yKwP2By8pv7MxSQqfsorgzxrggqOdsVqGyi32ivBI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9eC4rSa/B7cCuwdFOOPVQpUwKNk9eTY4G5OiemErA5R4vJPJW
	CPsq+qHy5vnks/WKYo87fkAZzrQOdoZHpDpwts9o3mp9Bdk7L4A6CUBJdWYvThQp/CqhQ/fLLcq
	Hcjp2hFgFsl7mHGHRC9nBqRod4Z3drpHRojb+6Bf4ZWrToL15E+rcvF9rCxqbsthNi0G7KFhba7
	wg80c=
X-Gm-Gg: AZFdTZcfNaU0TnOY6DvzIL5JfA2zS6OsC9bmr02dj8iJYfy/F8FCQ7XOpIrRBWJy8cs
	WF7PK9YdilQXm+G3DQZRKlBcxqj4mlH7T50e2vt6jhzzu3rcfUpF/d/AoCfWFK1MTY+TJX9OwSB
	v3CaLwaeG3cUM66SILkfw0Irijbc2CodDsKgtECENT6OVFsVnknaVec8OFbc2Qsap08hCjmiHdW
	8KoSnRNEqWVYASCtsV6FhdxxqBmGIc+GjuWpSoM35VQKabUH0wSvV7C03NvKVHKG5QUJo+r7vEY
	LqoIVekqLudifaQ0x8cwL6BpLEJMndsFX2V9jMcbtfF+q44chrmVCJpyd95AD+6IMpWmpU2Nymt
	YpKbLjru7QrJ+2EE9PujAY9IMT8C5/koLVQtOv2MDqSIUvZoALvR53MFAL+vZk5xqaM0QGngH
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679103eec.0.1796192062033;
        Tue, 01 Dec 2026 22:14:22 -0800 (PST)
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679052eec.0.1796192061383;
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:04 +0530
Subject: [PATCH 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI device
 ID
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
Message-Id: <20261202-b4-qcc2072-aux-v1-2-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX4pa6IGw5mRw/
 bWNngEvlERSvUeCHU4/wsHrgGjtKoaSnWBr1d5AYUhRSpiHMcSRep7/Aj6PvGqU59XiOCa5RXLY
 WgphNb57aTFkEybZRJvH32Ehm4/qn/o=
X-Proofpoint-ORIG-GUID: Z4IfZhx2xgm16mHzwzFxODqu6qIoVowA
X-Proofpoint-GUID: Z4IfZhx2xgm16mHzwzFxODqu6qIoVowA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6EG4jpJLDuVi
 Va03lqA05Hra/mApD8i0UVcwLMcIUGaa9qBMRIK8ezybGak03N08nJ1/kDez14Wo9JopvfQvXri
 PDStN3DSjD5MHwchu7wnEc6POrzWD5M/jdVvREc5zSdFn3AUgJQVo8afeilPTvXN55vuqctbbyO
 nFGJKz9GIw2S2prCxdgtbyCBbf7xsoWCApw+J/m1Owu2S3wIW8oliW8HXi9uITvhQxxYrfPii2q
 QQG8hdfq3bM9wgdOF/L1LNMAaUsHWGI4AA7ZDHGeblw2uQ5WqV0+dJGAHc9PXyk6fmYvCfbLBqI
 t+4Zupgt/tlrHIrgsGOnhzA9qLSLQ8w5vVmjDZ9tY815Ofcc6SBsXASADslzd3UiO8L3tQbvGF8
 xW8VEiXsvbEAJHAXO9yKGCoZPOkrn7Naerx68kb90nS2HsaYADJltDiAgJcpM62wpFCtNVvFzb7
 g4rD44GFIAu2E3gu12g==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fb73f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

Add the Qualcomm QCC2072 Bluetooth device (PCI ID 0x1112) to the
pwrseq_m2_pci_ids table so that the M.2 power sequencer creates the
auxiliary device for its BT interface on enumeration. The driver data is
the auxiliary device name that the Bluetooth driver matches.

No devicetree binding or compatible is needed since the Bluetooth
function is instantiated as an auxiliary device and not as a devicetree
node.

This is why an earlier version of this change, which stored a
"qcom,qcc2072-bt" compatible as the driver data, was reverted: the
compatible was an undocumented devicetree ABI. The name used here lives
only in the kernel and is not a devicetree compatible.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[wei: rework for the auxiliary device based instantiation]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 3ff21fa33e3e..e11bf5a28b0d 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
+	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },
 	{ } /* Sentinel */
 };
 

-- 
2.34.1

