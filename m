Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091762;
	b=IM2YPSCd+A4Y7hUdW+3PRPzZxJ6dnFxX7FC94FDNXbi2SafWya3V70pQHvuw48mK2L5z
	 Wf9GyHmFGv1Vlq5lM4omlGDgLIOcFRX69d8CYqQCCtHG8FzIYyQpdXyx4q3nvgf0GSLp9
	 6ke3TxYurNxc9sLCEOPeYsmvcrCKQiU8G8pGfZ8X6riCkIdt7u2XfQrHNgwNNi58b4dvb
	 Xa32cvqGJ8GmRvr6fn2I2TStqz17vh3SjqX7MSoJQdh/dUe4SgSGaUVGYH3nSDAUzxSSV
	 TJpAqA+Rd+OxvL+iAqj64Ou9/9XQj76lI5i5sYpuqnI28VWJ7Ln0DhjcCiHebiteYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
	b=LTFLP+jxqp0CB1XCeOHkSVmfmX/7AoXNxsuEVOpyRjmcBEGF+uw+MhhmBd2lhpGk+n2u
	 baDE9yII7DwmtETZBPv4Gdwkk0uvjWJxEISLjFB7FZEDWHXYeTJvA92wRlV+b8QL/o4IU
	 sl0xyGysvUoVdle62JdSNvNdmwPr1kjGEqQx0bXV1/zqyo207qAbMEq+HBx0Tp3Sxd5pN
	 VL55wkyf1zLSqybiIUMTDEdQWPr2eWG/Xxj0BPmM9HV3UWw1xacyIFlMh7Qaz8nEoNSJp
	 ZNjyVTY/Wq5BTSNFl6QUWGJc09o+YQhFb0iIKEA1EihN0TLMd/zbybPRuYhA7+tCwqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PCtLMe+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KL+GZINy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21293606A680
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 05:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21293606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PCtLMe+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KL+GZINy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sl1A519507
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 05:56:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=; b=PCtLMe+mlcN8+Gr8
	BgN6TfEFujV1Ha6LRVI6tG+85MlAD+kkOITGt6Y+CjUaK5aaOfRdCIz8uS6hGCBl
	fSpry09LpsnaF72dMAyRtNsKIRDm7RligLG4tYQagTFNttl5KiHmrFDwdQHWLHIp
	0Jl9XT2n3ksrBj1HtdrDCoJSHZqusNMpT/qZCk9XvPZKxuoo3oYy1exIFj+afyLo
	6e51xup6vNz3F4SZUroLgZbgygvzrZDrGJXeM2nzqkwyRk4hVpbrH0g5N7glia6j
	aQSK3CxBtzUZjk8hiSGX919lA5Dqey2O4G9tSb9Q28IJq0ykYNAT+2TKaSROCIjQ
	9xeMmg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamsfgt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 05:56:00 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3571493eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 21:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091760; x=1798696560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
        b=KL+GZINyVAKL+AixLtEf7Tejmgqwp0k25BetGiN36wyihtKwfdav02BvpH4XGv3bnJ
         uUyAFYN0Bz2s1M4dg0kJvvfDgZFruCTRs1Spp1D3wwSR1Hxlx6Yc3bTwUNX7wfZQLQ2U
         t0RlnF2gQFZsNx1gIm0WyQQ69USdqGDeW2GzbUplfwX27qBh0kYg9+qB6sb2Djxa/1LA
         Qz6g0pifKpg13xMRTDGdOGOcvXdd+Lw3z91JF/1KLLKLiqztXK5+I+xiHgvf50URxgPY
         xIgqMUAiafI9Mgp12mMkLMUqiVMZV4WKKvvD9PNQM0i1N/wTW2Q0lLMNKtHgFn4FBecA
         cNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091760; x=1798696560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
        b=AyQ0b+ot02q9nKsm0FllEBRBCrOeAWINcv/iDI9A4qTbs2y0w9Nyclz8Mhk/II5Tyt
         Xu8Okr9GrIlDk93KQQU7YtOoVkuV731aq997aXAKU2VS/5e+RMwi2upQWfbteqbE+hc0
         i37FAyugyjgX+qdQHiHdMisiDba3/LknV2BFmDpssdadiE/mKVWY+7GPqrPYWnZvYDER
         Rzk1R35zPlTsuQKNJB/gJm0elcxtN8M1+m5QyqaJgqoev0atG+S3QnlvdlR9U8wg/glI
         ul74uP8S9Ancd6Vg6QaCAXrg7klHCOitvE62wWWoQ41ajA4wRYkQHxLZIuhOgfMwghlW
         omrQ==
X-Forwarded-Encrypted: i=1; AL+hErHPekdkwJVCCUWAZ0AM7A3eC+YnmEVTIUU7B+lLg9m6vvt4zhvmoJZGIkGso9ILl0Qak4jq/aICHjjFLtOihYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj63kP8T92YOJ3hnDlYFMem6lA74Tt+b6Cb9Vj2pMGJcwE8lw+
	vy17xjatUA9VBzsv+1qiyRpvw6rDhQQCLWTfrk/Dm0vfMkAqpnfZrTWGjVPxb9CBZe/kwGV4hkh
	X3/6pyQvPtSPKoYJ50FiLFsKCKYQZHLHlGBINoOjLrrNAHlcCe1n37vupDq7l4tjuz/VOKEY=
X-Gm-Gg: AZFdTZcH6x3xpREubI9C7jOh2jHApX30hG72EgeO50QYdsIFb351CI5I/pZKvdnf+nx
	H3vEMrZhvsSzJassfmOLwTmlVimd62D6+Ma1BOt8wIX3aIO5Y2lUfVr0v4iCYhJiTEFpN0Dc4eH
	PlI0/R9xAXtLTnRHiqc45jUvENGPUPhYkAOix41+pA13e71ZbHqFF5Ee1aoiGU9YJF4ZrzF5iEU
	maCQxTZxUH3K0o7bzkSq8HnevRjEnhTjRyYkxqUUmJDt/ikkupKiGdp+nE8k0bVcXFlNrtq7ZC2
	eMT0eyr+ExUVRI8sYObbm/z/ZepZ8g6a5y5LExuIrktuywj1VNXJQLxZPU3m2FXesI/AxmQJzNO
	Y8+QLVsUPzXV3zzw3ySQIPgHIIzHgbHS6bZ0kZDW6g2t0lp9FE59usyEs1m/eEmSz7fq1nWVaJ7
	ly/4wqFU/HIhDwy4E=
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38b182e1c50mr10207600eec.21.1798091759970;
        Wed, 23 Dec 2026 21:55:59 -0800 (PST)
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38b182e1c50mr10207584eec.21.1798091759576;
        Wed, 23 Dec 2026 21:55:59 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm51160905eec.9.2026.12.23.21.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:55:59 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:55:49 +0800
Subject: [PATCH 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v1-1-a03ed9e00cf6@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091752; l=2162;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=//I9r4G3/EBjXq2OpCRnjyTXPlqjpE4HCEHyqJCRSrY=;
 b=EclPFvNjTis2PLCJRb9A1GJAL39wm73geWgs/IlqEc6d1TFUBdISRSqvKN+nzVlosRB2H8DjS
 5siyd6MIZbwBPrLVyf0Kg8d70mNtAOS6x04Duc9i9M8dt8eECTouKYh
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX9NqBsK6jna8k
 1QQGj3NGeKHRCNomwteCg77cf4+3XZaF+JN1d27ImWIK0OnuTji3kyoGu4zwuyy9NEPmi9gr53w
 1brawyTF94WHaVEmr6uziGoCIwyhnTY=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cb3f1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=7hAoJUSlNsUySIfc23sA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: Frsg95xaI2PV6g72tH65PiztD_PYlWod
X-Proofpoint-ORIG-GUID: Frsg95xaI2PV6g72tH65PiztD_PYlWod
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX7UdsjUpDvcTz
 60FLAgPxsfjaz8AQOQqLrY62LsFRrf1chuBzf04CnEglO08077Fqu/cLw2zWPGg2HDXa9CQEnK/
 oFiTYiGQVr4+D3kjdZabGdO2QDRWKZ8wa7pT3yIgAeD/EXxNUnt8eYQs+PdsfD6+AbmatHI4E0G
 /JlWQ84cMdCCxV52KlBiQzuJ+WSmPjcFllgwEqHaNGvpL1L3jbL1PthHO/BPv/Rq3i2uTAJ/4fv
 1kohlvyv+lCCPj6OkkxwiiRw2ZD8NLSY3C6E58AjBlA14Bjr1eDromAe+fsr08+3RVVxEQmNdm0
 A+q/Rw7XBKEXBILBmliMmq9rC4b5MRIF3auG2ZOKe3YAATJDFWI6CSJ5+H2p89nbqXfo1otiDsD
 oTpwLPcZnKxbSJ10p2R3DAO3ShYeHNkCAwZkyk7p9fRXEtzAxDK4cq+pwAArTDN6QfX+mkhZ4l6
 zk0LMORVjade+og/FgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..a2db04ca91ea
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,44 @@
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
+  Key-E form factor. When the PCIe device (0x17CB:0x1102) is enumerated,
+  the pwrseq-pcie-m2 driver automatically creates a serdev child node with
+  compatible "qcom,qca6595-bt". Power sequencing is managed by the M.2
+  connector; no regulator supplies or enable GPIOs are needed in the
+  Device Tree.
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
+            max-speed = <3200000>;
+            firmware-name = "qca/gnbtfw20.tlv", "qca/gnnv20.bin";
+        };
+    };

-- 
2.43.0

