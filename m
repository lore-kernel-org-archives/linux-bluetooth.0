Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015350;
	b=zNTuz1JAJHLD1b6r+1vkjpK01ZRnIJGTyHDEbuxTthN0RD63JVxIiKCBaNG48GcwqT6n
	 85jpC9AoWAkeCFTzlb7PAiZ4IvTOFkGa8sbBqEN+byvZ/SnAzH0oenE5TuN/BbtEH1z5y
	 79c8AbYAnwc75LoWZJ8WiD3e+CiIzSqdaSiz2NYzOfARiy7wbZ0O1sf2E8cEwxCorrdjl
	 d340ZkQzfogW8VMZt23wNZSaSYdufyIf92s0YdxPvK4R477p/7vkkAVyJsO9znPmzWKib
	 oWlImb4K8j+vVZ2eg4xdNmf3p7PgZSt2KqPr9wCHYJAg6Svoy5lHMfm7yKwIjSilw+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
	b=e7Mc/QgyZ965gxLYLqkvvG8+XM6Vq7YQVT14Li7LnV4UEJlLEM/47icaz9w+N1cN+2vm
	 vPhl3V0sJg2pfIll6J3cDvzFmDdO3NQ6RxoxzYlHxHOpcS+hF8r+E7hAakYiRsRISlkOW
	 HP+hsdKgQofWVkLG6q+VvmVetAyNmSJl0kmSTf4JeSnt8b2ZVBjjyi15PdOLn4Yzv+FXz
	 xiya0JvCMA5ZwifyDqmMXVFggMtyXThreE22eUfDuaIIPy3gneww3oIAZ3kIRJXHnHGVn
	 eqakjHsuTpKPMq2qNyRKkQIt2sXvSbYIkWRE2RxMuFYLByWSz2N2Lcr4E90BBmaPmRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD5C606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7qTsc1631299
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=; b=KTxnaga9Dhb3Lmt+
	/ChGg5s7i4PL4X/LsDoH1kM0M6MPxuAhmhyZau+cP512mRIlPj+Ovt2XKNGvgv81
	NX/h7aeJFBITynkfm3UGWQ6UKjRpTbbDKUjnJgEOSVxqaI2P8n+/5FXysXc7uHES
	ZegNtMmV/kClVs7wHWHKNkeJ8trU09EnHFfB9j/s4GNAyGCnxjTxNCvZoXwdlbaP
	tDW5gQtvPA6B09pi6YmTSbz1F98QuVjFmCrZjYgfNKe2d4kD1xQLkv6HzjlvJcWV
	xnanOnxziG+ZKpw402IJPjN/vjhsIlDUfmQZfL3pjjCtgqlNgd5pBAxWapmpksYm
	U59jNg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb39cs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:42:28 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38711d03e80so199109eec.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015348; x=1798620148; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=eDeG9zqk/jvgnBe8zbWBL0rv/0alhGVmN3DpBvtx6yA3bnyU7XWSf3xz1zqpHAeU/J
         XiEoHThM+O3LUwCMZPCDhaPfgLeme+uJ/+bhkr4D7+S728awYn2nm4x8HHhw49LqmXc1
         XPRptY4G0U3FZXVn/nmRaG5j6fAKVxhKG7OB9OhTA+wJJkS2QT66XDvScVtvbXNDIRyv
         q/JoFdgLb9677IhLkwhyyKY4lXMhg8DPGXDnI6xBiEzW2mVsuOGPOzse7VYRauHoy1UI
         1ditEgJz5NE5jRW2bHm0esnDqsbupCWSq/cFVce6ly2nPYQ7ORh0Nr8IApvkMm16jgKp
         M1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015348; x=1798620148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=vEt7FnJyj52NtMLkI3NUbxKwRLCHfgIb8+HHJ36KFrOAwTYVLitVED6+HFqdOfHA5h
         RrMGqybFeEkwSFExjSaaxGwVKzsy00OcVlJLsCCVPMGvA2lYbwpn39/ZPC5PU8a77w6a
         L1Q94SfnDgXpJuZDbQQwzD6Ovbwdl+T9nPHT3zVgOLnrIBA5Z5nHq0VthWOdZvFx15Z1
         Ih2NywdApupt8R5Uu2pC0AuebbxBmxC/eTVJgbDU/J+87dTn82obNqBQebT3uHin7+qi
         LJZ2tao1KkndLz9tqgzOCN5GztTZ7PHokrkeVyFlTS0H344VVBMUxqzw6SkNgV8GgLWH
         cmTg==
X-Forwarded-Encrypted: i=1; AL+hErH/ANh04YH0w6lLd4kNGZS1sjcRW0sOfsed+8zY3CZ14nud43yAVb7euhlANYnnjR0r0jkBdSxzCzrMMygZYFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuRKjN4kagzEnhTgu+M48Sz46v6Ev8kxCPkK9zR61Jq/M3yomA
	sYKbHnQDmBydfzm7AtbH3aQ+MvWgpMuz16qsI38YNNkxInoxxRX8E4PJ4lhGH4bn5e0e6tE3Jx3
	eeWHKbspYbYvl+Ew19MAdaqGM7VhnxbfEfWFvWWAG2jPhaXd5nhWTyjncPA9TjJBF/ZriEAU=
X-Gm-Gg: AZFdTZfdpQagHbiNuFyvDXz4qRtD433+/q7aAV173F75ItvlOjSQ2rEAGufP53slMpv
	AZId9S2F9vuV8pOTFpkmZ8EYVwhsIntiUGpQfUMPYs+ngtm2w3dGE5/YyDU+RVc/yzQFT6JORiY
	7o25tPyU/DAYFQbFinwdPySgkheJsqXG1LqK40RiAZMaowKKh8vM80iiBIfFZtdI0A+iJ/IMMvF
	cv1OStK7mRZGfLBBG/JZaDBxZU/u5JtN3DT1Z+H8skwVbrlyoSX7CpR6+688OiCStHKDNcJNt5C
	+5FlD+RuGK673bNBRtFMHTvl3IO/KcR33mvznzmDWa9sVPmlPMxXk1A1Q4zAFK9uH5JkRjmSQV8
	V4ai2HO6WiMpSHNLCXERdH6ANFgd2hG1UepUFAwAWRwOi2pXRHSTfoxD8SEAV8tIzYriKRZ3Adc
	kgwi+UEBE=
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775499eec.2.1798015347932;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775474eec.2.1798015347450;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:58 +0530
Subject: [PATCH v2 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261223-b4-qcc2072-aux-v2-3-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
In-Reply-To: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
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
X-Proofpoint-GUID: sgh7BcCWWp-32ZTD1gyp5Cs5_RmRTEYC
X-Proofpoint-ORIG-GUID: sgh7BcCWWp-32ZTD1gyp5Cs5_RmRTEYC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX9eBKWW/tKFbS
 D3LPKoAONYj26ELbKmD8xAarkV27c0azwcHrmORKHvFAgxLQ4x9WQlxfVuxRWfK9WPrlyCIyjMU
 uog4uU9r+hzpbIDssY2BF8Ofuo3x4GE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXwrDtYhumnCrB
 Lo+ScVcDNZM/XsSu/lJz96YaA6p+ASfAgccip3tueapDQRnaeZQ33NWw+YvBmB6ZFkZ5x90tBS9
 HrwsCaqqL6LFzCD1R1Z6XMoYzW1nHJ2OE3xYmUINwtAiC73go4qAwhkdkwCFNsIXX2HEWri/DWh
 D3rK9Np/99ObcUtoTo2egOrUyPT+NxQE/ksity15cq9OZX3ZFzD8HeWBpp2DsLHYwsLIcTRY6Z1
 tUqBhlPleK87TwcDFk6JCQbPPo30x+oG65BnIeocYdl1gMiKrZM6fJx4Pxb8kysthjGvXi9aTTP
 D3ouUscrzFaitr3DtzLVIHSZzqFZ3uk+N9ZFN5gthm1gtr9G9zG8SMv9oGeH8cZ8ZS6rcC0V2to
 LWddLTIS+Oh/iNGFG7tQzzJwztlxza6pEPu0FYINlbHXqQWDTfRZh7jgsVMILN6qJ1gn7xJOiX+
 I0mrB4INZIUyZtwCEgQ==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b8974 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index c0361dc0d960..24d166a4579c 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2986,6 +2986,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

