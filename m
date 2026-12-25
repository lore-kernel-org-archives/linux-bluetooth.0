Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211794;
	b=kVWEDAJvEr/Ju5NfkN0ZHkGOPo5nbubYNm8E0kjojLx0cjp7JXhXZIEOJs2F5xB2Y6RS
	 AV4CAUvvXK8jpZ1HFKpllVNW6Q32IlCsXtRCSuLGV/az7O5ETlqOFAOHdIhx/ZrkJVuoB
	 pX7Il0WsS3QA6s4YsG0Soupwrk6DqXP8MIuVL0TMXrtSpF7/bFT1Ls90DU8bY1diTsDL6
	 5YC3rHXN/GLwgK/OzIKFXfPKnRcaQYbkX9e+DxC3bWTiMuYeXnizGQQBxRHWsXmUA2DvX
	 jjJwbE9GDiYA9uYlP5oV3YsSZjEhKRtxU5qHniIfOBZxtaMFPI5QQsK+WO9+lRiKsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
	b=vQ5TWVDS/4U8vjZcnjTAbvnjK1gyYM1N7sUS5rqfASDgi+7N4XnvdIOkXlpoG5e3zFzi
	 TlX6j7oVjjh7lYe11jyD0j3YR3++8629LHvBFYlF244ysdc7088oDvsyqv6GRT2VQVbev
	 j6QymMyt7PUiaOZvSAULH8Ja5yzbUt+6HT59u/x1yuqceLgxoPWzSbJSTQJnxFFt+alJ5
	 y3TbdLdosaenPHBnlGUPkVJ4S1h25bnSs5i8THAWrAIFHUysOQQaZBfW5NT/jJCMDslDQ
	 R2VPAQjB1zGQChPNXu19uQM1K5WbNkZg6MMC46sS9gsQxaAfIFkfPGw+/jFK+tuC76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyVhf909;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5NSgDPj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B0E606A33F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B0E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyVhf909;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5NSgDPj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB1aN3420898
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=; b=iyVhf909Kvo2LsfE
	NwIG8NNSfyGN5+fqsMiR0r4R78QGpAgKd9Kd9Byua10EFEui9eQKwe7emMBdI8lE
	IoICBMBbKBRizbkt+IW+Zodelmt3iOP2ZmTIwkmxAL2vMfQCojLouRM/owgTbIzS
	lVDPey5py6ubPdEbLQ9hpjRBWNRTtXm5M+ZXb2nAwpfN06jUnRvkXICcadXOBPV6
	98CXz7IjNyNa91taSsUyVk51QRujHDar4BBLcwIUXYx5YpV1JAnzjNLy9YjC0S7K
	IJxRFYR0UXrpK6ZXfDoz6S9XPx8vUkNHxbi5g/l4mRNdfiVNrns8Qe3IfBYJ2ZVQ
	DjO+uQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46ryrs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa7b42477so6198199eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 07:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211791; x=1798816591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
        b=O5NSgDPjtOgApOsa/uZpmJiDBaKS3fPNqio54caI6z+V3Bt0O6OSfIQz0E6g+M5Ij4
         C+U5m3y7BqIspQWr8GSDPCtWmS0hkC/oxb7+REehYy+81AsrjH+QjkSb3vKq4Jy604Lv
         jurCeCkfKc3mNaeFnHebsI0Gg6ZI4XVXH501nAqxMxQFoDNjZg3+BlcmXEUrJnomzhUm
         faCMO+Ize70wJOSXOkl0Mur1ROg2DpJEoamBekRvtK6d0Nl87xYwPwsHoNpazKYAq11Y
         Z2NRmuALHtt5hComa/TjXWNj1eYjpJz2PtdGvQw/7PS8PFoityonfp4hyFr6ApwPmO1L
         OgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211791; x=1798816591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
        b=OSSMTvfvowcKgSHi1ae62a9aqbzWTmoZ+NamWrqikMZRlLCiGYvGScvO1Ew+PbK9uu
         zO5IiGCoVdLP3CKs9azYRZ8ojT0gPUW+Vqnw9N6joNHyVQzYj69S60HADWFtYKx1H8iU
         IiTd4ymGdXqcRWS339DRlNY1TXOaV8OxlDvKRs1QAGHxD/ZYPEWa4SuAcunFez5IKjZ5
         2DumO37jcMokhUtiz9Qm6nsj37GPiWJr4wm2ViiIksJmAOvAt857USdb9mT96pHY1fv7
         XBROpVHUGCjLxvc7e3Kc2zJfwz/XTJP22+oSaHPxAomSVxhEL02fYXHSdF/7c6GWVlcR
         TOUA==
X-Forwarded-Encrypted: i=1; AL+hErHmqW+Bs7RWiaBvC87wxjXF9CJ5O5aENskgO+MkBE0+w6neYrJ8k3sClF+drmqxAi47vV9uiRmO+MDnYmb/fn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGZGQYBYEnyrM+rYfHiIB68uRchAPgNHtF0dPk0fMb+MuOCUN1
	1F+5k9J4e9r4lmSNvu+Qv3NglXKvK46FGQmlGANG1anilJL0+mOeYTL8v2VSEM++ga/neMFBhMM
	7l8Wm7brkjhAhiLRpN2+DwkyAdsryh9gYD6tOeZy0fJiS7ZKvp5tV57NZ24tX0+YVAA8Rs149/R
	+AavQ9BQ==
X-Gm-Gg: AZFdTZd/6sCZvsRwiaN/OduDFwNYaEo39xFAOJVc/XqBJ6gNPz5zJnEMq0b23Edloq0
	XsYcgtIG88H6GBVFLqOOZ9cVCdTOlHGqFA6GbEkbmGBgfgukcbXbZfyNw2geNdUwwqkrGzCqEqz
	e8nar6n+hNjrHFLf63Z4X9QdJ8yepeWy7EP0Dy3Qqx62G6PBfZhr+82opIIrDdyMgorfovmxXG2
	sAJg+k0M+kyWuasyy3DTuTCe9r6GIp2YCs0LE8qL1jBn0K5GiryKS82oIvjsj4d7bC0OwtDZIn3
	bFh7atFSGdxgTBJf/8mRR2EETJ3wBSMxanexCqeOw2DlDpcD/lJySLhV20n6CeZTTLVOuWfiCPc
	1eDw6us1uj8QTlyOFa8XgV6flDVPFkSue6NuorQACTq+2SuqvQkiBoALCDkaTMy3ZwRrI09G7uW
	Y3WtgZu4Td5RE13f8=
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr15271902eec.25.1798211791503;
        Fri, 25 Dec 2026 07:16:31 -0800 (PST)
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr15271861eec.25.1798211790977;
        Fri, 25 Dec 2026 07:16:30 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:30 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:16:20 +0800
Subject: [PATCH v6 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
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
Message-Id: <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=1988;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=oXZvcFiNe3gkuXzMeiuTzQHtRQqgBCRMg8Js8qneHME=;
 b=gqZyeszBML8mYjhu1+B8b71UKSMAdxw7wPrewiwUlA4+wjSWKKp/mT437Pp3c2XMt//btbwMB
 AyrORTW3FsWDrmijCL34rfIBCR7x3KNEmANrxsHzc/BHS+UVWZ7n5Ky
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX6G4x8j5rppdn
 hsvgw7CwzkRr0haAS7mAbaxvli5yrfKxzYZXLTEqU9pKWkufiLEpDUsmNmFljeTOMoiJXHzdU35
 bo4p3LIZSnQhBeuEdDvibJx17RG0lks=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e88d0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: FipE4sTdbg38TFZYQCurrKX8wbL4yv2K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX3cORbIhI3UlZ
 2FQqih03kzZySrFGRFBR+wFwoPkBy+8BG61sSL7OU9+AvpY1b41SWP9MZ5mEoiCe/UdJsWZj6p+
 TquuudLyxbxcjRjRvph5NCzydxi9VwelDJYE3Zl4TG78BPOJkozE+vg1EfrYxep+ub1WMIQLvor
 YWCewvJ/ruGwtsshYjngOvxA4pblZ0pcUOx2R/YnIDnLyEv3eX51aEUHhq/os5FePkoD+zOD1BU
 TmXvCZV9rXxGHsa34VPpbwISG1sJcgL2JAQ3quY1sSwT+N+1fxHp349uUMxARHqWN/DMmJUGIzp
 iKdBbU2bw0BGCFs6cAT736SnIosnrOkA7HJ4eS2selPL7jC2a+gIizCMRgyQDGYJerpa3Ynx8fF
 eLrk+N7TYqs/jiL6FR3cG4BVlO678r0Cj5xmKKjNp0TSyLAAk8h5uIYY4+wkxOM4AJ2nC/QAS4D
 bdyuPyZHGZm0khvKnLw==
X-Proofpoint-ORIG-GUID: FipE4sTdbg38TFZYQCurrKX8wbL4yv2K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250060

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..c301afa7f0d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,41 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. The module draws power from the M.2 Key-E connector
+  and contains all necessary voltage regulators on-board, requiring no
+  regulator supplies or enable GPIOs in the Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3000000>;
+        };
+    };

-- 
2.43.0

