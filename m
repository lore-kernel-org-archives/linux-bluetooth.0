Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100196;
	b=rI0Gwj7QbG5rLSZ7N9eiUp9U2OrhiInHQ6sogkD0fyKINO9VvxFncViy3fBpZ/yG7cve
	 4rHgNJD8Tgz7pYX4CjnbKq9GDq3hslny3K6eiZJwzdzMUc/St3OGZ8WDiultw1cuwMR/X
	 d7HAp4YF5XOl1BB6Ti2DYv6hL0eQ6LiX/qPxjJ9pYlw90Y1lt96BlopHWzJfBF6tNXBjp
	 giVEquMVOEAmJeAiVcM+7dmfvxtQROJTNRc3XGWZ4kBn5FS2DuoSZpkjzU19PzB1crLka
	 nE4Vl4FNEasmLKn/2NIT4yzoEpw6HiPYsoBNHHqFlSnCxkZt97TY19WJrPTJrxmECNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
	b=JYEx8BwCYS7Pkn+r2WrCgq8j+EH1a+uHQqfosbFGzACGlwJBJrYGJ2kexiOtTx+t4hfO
	 2a0Fmy8k6SjwKpY9SnLYTPxOeE7LfumO4aj9cq5ht7seDcIvI+ogW92C4LHM0OW3nDoYX
	 6EdzecfcKJApnVjSw+iubEufhxjGeHbEaF1cZC9TMdIxpHzbz37J0DWHmZIeltJr3oexI
	 JOzZBznKDx5kjGsUmMVfjoTA9mdXSsAtcE5lmHspwNFvOnnvI6bn49gKeCcQ72bFTdiVl
	 QTEtp+Kjw1RaZEuAYapJeoPLyAj6I46GIr88ySUlzT7RNh+pYBwr9i/6BhzHm5eD5GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aV/11yOA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU6OT0KC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61197606A33D
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61197606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aV/11yOA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU6OT0KC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SSeL804766
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=; b=aV/11yOALGPbphrl
	mS6q/jGJtGmTfnIzd4RIYjOtEB8nFQ8GG9V1SMolJ6Exy8kzN03l465G9SSOtVNb
	Xd22msk5+o487BNwEppdqzpv5BGX2jZf1btvbz/8Ni3GaAl9TMjJF+Tl0/0ecRlV
	VtrZN/24GvYXzSkSVUS2d4Q7lytVFQe15H8s2OXGSAjyDmhCgmZmUZiqXijidLl/
	uGnRt2KmRhwWoZfuvn0Bdop3p5Z1AvGhz2AbPEIduxglg1a4RRtG4zohZxZ20baC
	NgWrwZs507YnFRD2Vu/eH4UXdeX67MeLKZuqnvnAtFoEloD3pWjlhZQYdGJPEWHN
	2zIouw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stc67h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:16:35 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38d15a426ccso1240317eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 00:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100194; x=1798704994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=BU6OT0KCf2NI205DMmtgOfR5HCpInL8GyMw9odML3CW54p6aDUR6iFbtNE/UzNXeYS
         maNWs4WBIl7xCqAYnolTX4Hzgj4J36WYB9maO3OAFw0GfoPU/J3oE6sPygeiT7RwwxCl
         y37PX4idx7d10rNk4RCrWJTac2Ez2p2auzGWhXe4/A+b3WqANKHFf7CAgzmY8qjZGPkS
         YMK/5oGl/GF9ot/bxxwdN3DXipZt8XKLi/6FfPV8xX4aKMZpCcUiRoirIG57H6KBdAtN
         6XXO8gr5eP3M2xgataNQPQyjCJzNXAyopUULNtDtw5QuIw5pkQlSBrLcrbhYlSOcRusk
         SJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100194; x=1798704994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=MlHHfQFEKF5jWcNGhzPzbUTBH/Gsxi2FZzbtewd1H7xgYELiQg09EiHVGQhzVd40F/
         LsgPkBDBoD2NKzN2fX8u50vQ4Yc/sFwEFzj4Sk/WjYtfkFrsxsE9tmyMjys4apYDlbKK
         M7JmGEJSaQtAVTyiv5nb3H4uCV9DGsDJ6/uN+YArj4AVIRg6G6dyTJtBuQZ0CWTWfnt7
         fpZvsgpTlT9YXag2cMjxNiXc95TzimOf/u0LX7oDZ0XkJvqxRXuiYcOFVVZPsEZgGPKo
         idHnt6jyipvqNuwm/ElN+iAZQrf0WoJsGLbxc3am7ddgzuQ05k08+t0bjwULgWZcs4Je
         BQSg==
X-Forwarded-Encrypted: i=1; AL+hErHVWZ7yV6gcFG5OXhcMmBiL/n9XEtx//OCe7MSSmrOdu23IHVI8o8Ws6cpDGjM4Y5mF2pXnQMonojV40k6evfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyHjH+CG+XRmvbVe5uHboz+4FxZq3Zul4U8l5zNOQD+I9cK53R
	9gop9ZypSm3IToQQYjTSLeIBzoDJqfSx0dECEdZIT0YQEERth7/sOb5OzIgg+kw21lOVkUgqfSH
	P6dU3qDeZgMjU3gqZmjq3zRTO4QtBjmPplyJiPNoAlakaW9pCKYK/9HVe7u6jkdfxyTNzoDA=
X-Gm-Gg: AZFdTZfbVUHrWQRCcgUqA3KOoIz0lQglLKRnYyhp5EwMckUfX1VvnZTSSigAJnumM6l
	Rv5p5HRwo5BKoAkXFGVHWNCORwD4U1N8AOgv2B2nGGsTsfk4WI4LT/AW0mPVhzXe4KhWQNNq1KS
	cC1XOkJFyxEAhxMgvHq6HJYe9O3y9DsfiImF4yLRz71wHa7TtzOU01gm/j6DfqVuI2tujfdLMUL
	x2JDJ+OAre5VSl3DNvKR45KvP7CYA3KRjA6/veTnLQ0aqKaPf0xA9OAdRI/q1Muoc1/GcTYW3DN
	VhawFggMMoUiohSK0HTtVMG7ivl/1xt/xwZzMrc/jq3YgQKVFMtPK04+Lh+9PVCZrFdQtxa2uEv
	r/K1zPhkqsKadpBaL9tjjED0hfCm9RAwiAc4l+4Wp9ClBfog56upohLUMMmV1DXsqbelKv69eEY
	UIST/a/5+w/0XT8MA=
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11302772eec.8.1798100194194;
        Thu, 24 Dec 2026 00:16:34 -0800 (PST)
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11302734eec.8.1798100193559;
        Thu, 24 Dec 2026 00:16:33 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm60862913eec.24.2026.12.24.00.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:16:33 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:16:24 +0800
Subject: [PATCH v3 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v3-1-49834b21deec@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX4BBRNr4ARsCK
 g5Z6Tjl8lirPnptF35bWVu1YcovjUZ2J38IUmfUyIDv4uaRiiv3iXd5umIV1ej0ZkEziSrZl0fU
 Pz6KNh+yu0bVhllDMQdrAZKzKDZ3OnU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX0m39Oqso7OrP
 DquHfx7mckRu3tlUbIUyRee1iZOze3FcV4tKD3cDh9JFjxgSh+/xVZnvBvjRrhGo6SL846/Tc/A
 i287ao6V2l+mPmAejGUTcMRD3oJzjLslGu1jDhai4tjGMRuvCzVP4mGSmQYZndSwM4BcHQqv2NF
 qEBwCT+hmAZsa2+KaYoZ5Cfr9y3vAawBJz3ie5HyT7AUypN6yjKFBB9jJMWUPHsbAUkiS+aIImY
 BXWIaBSWtw9mFzgOFH7sbNPwSFAt4SRhLze7MOmI9h65ZaE2W+jnzbAzktC83qtBMY8P4QtLc5v
 OBdoEZjud5dPoP2CWr1LGIVjqvhzimh3csrJOc++UO2802ZLmdbpYaeaQu9uEHbCEbxSJf0Uk5i
 wTAcJMXEfctU98wrUqcRQmEDqbb9KM7cZe7HVrjJxA//Vt5eNZnAlrsZCXt6ee33rXTA+lboDjc
 zb5GPkTmxZG1TmQP+aw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cd4e3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 3us5hV_55CRfrUfBb3k06zzItQsmSwLZ
X-Proofpoint-GUID: 3us5hV_55CRfrUfBb3k06zzItQsmSwLZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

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
index 000000000000..ee06a53ea26e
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
+  Key-E form factor. Power sequencing is managed by the M.2 connector;
+  no regulator supplies or enable GPIOs are needed in the Device Tree.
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
+            firmware-name = "gnnv20.bin";
+        };
+    };

-- 
2.43.0

