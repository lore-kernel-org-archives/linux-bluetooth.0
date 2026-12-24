Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097853;
	b=wI8ZtDdxx0ziRc5LJYEDxhYI6odDaYh+hozO4hD90HjoCmzG2hDNRCZr4QvAfhS8vbZA
	 zXmzbZfCOuq8PKQHQbDl2ePv9eeSxPaQFYWqFsVnz2ojGXoWXkxjBAtJ9NI4KE7FL79lx
	 +ABWt/DrPW/Hs2CGq+riwWjOAV367zCFGKJLIX568Brr50xmzE18fbVIbknSiFZURIwXq
	 YLF6fjIbboTHL6jKmCzCwBBPdcT6TIwgV7AnVD23f1uwPjILCCtQD+fLE5YEKDV314zPC
	 OCXF49JevZEvVu6CRoZZ/VpI2KrCAQkfVBX0zrKwyGlKKN54w+p0vhnni8xG+ZC/7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
	b=WoK6ZfwIpJEvfVTcv9pqt/DFyxb1ecDVIctwjMT7TzgCMnDkImYWcpl0NZ5zXxRZfK3m
	 ezYDkhtvFccwJZQtcRLaTbP8WenJ2eYU5aRS10qltGFhZHnziMlFPzruzL60y3qPObgiS
	 3onwJ7TrFupN8pD6+KQg3djpJ5jmxF6BaYE8/7y4pTVUBlqFEmcsYaIm9FRhJEplbeu9j
	 hBSZSom2Tx7eDmW/taMfPtWZ0pcISvMWPGG61BOCbMDUnbQRbLHTfAbAun8uLCWDKslwD
	 RWWeVq0sMf1kiRbCo1egtNr0tcevn4p3C+Rl+cwnf12aQisg9jajTVcoDjVUqYcn2YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or89KMWl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi5oJAGT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D2E606A320
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or89KMWl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi5oJAGT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SZBP1470693
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=; b=Or89KMWlqd7Bltlr
	cyrh0iz+zlQQMQ22n6/YUFG+VQwk6Nm6n0dkgW/TIRRry7Qdds9g5PpyJPkOQosX
	vMouaRO3eT9DebNxRQALoBgDVJBnVIaxqyrVndXLUcJFl8gWBihwAZoqiahD8I3M
	hU/MTJKiq+/CyM7YRoJu0KQmkcEBMzjUBViVeM4gLaazzblMzsrl4YOWfn8/PVK6
	AxzCsRulyDt26OQx7cf/QnIpBnQ19cGXgSde4aSoonOx/HMqtdiWUFRV8OhrHqUD
	hwx3UvztltjhgAQc/FgP9yJF2BLDVY+DXJp/u6atoplmR1UAsIoh6HPqiH4D4bJ3
	Rr16qA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd95a7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f229e13935so2776690b3a.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 23:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097851; x=1798702651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=Pi5oJAGThkQUC0IwbZXFrMiBk3pAytJo8qrMF+BQFY1MHkhKwFXZkxG7ll5fW0DI9R
         aND1dkjECLrsO4pWUG/AOFjUTHX7H4d3ht0EVm0+SQ9tWW5CSsZ7Uu2j5J79rwV0xy5U
         YOgnzOK6s339kSUATotNlEFOisVbYTp7hlOMsG9VOPCWdjpbzPDTwMsQSNNUZ4b95k4e
         U81X0/LyQ2Io6LlXTOiyFx/NMFZ/p4fc1HHxZrbB7XY2dpg0MvjQOOyva9ddtlvFuu1t
         71QOLjN7SFKxQKf+7EF2ylCXNxBooE01D+pXT8WrP+cOjQp6XGTmMiQrASTIqkoeWJLi
         3/Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097851; x=1798702651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=mwGMsjbcEGbUyvYiTTIwB7Q1QBlCPkrjP/ymhWx5yw+WHKTTVnSNBuKa1czl/DNAXN
         dUbfycD+ofmB7AHjtxB9CCM4NjLY1fVsDzYenei/aRoZa5sHjgygmmo54zbbDAzIA45D
         JIS0+Ic/MzhfCaEKytaffw196IPxj3KcLT0lZPY4oZesirXvBXMol4Vvfp6fVtetREtF
         mPbU0ALH5JN8rA8NiLASGDgpOyCcRQ2OKrJkOC0Dmg21wYGYgoFIyKpoRV3oMHFw9Ccp
         o/kCGqmcb9IWELnB+A5V5Lm4XsPP70vZSe5f5DOZEmrBKxjOqrJ6ffzlW6XBLe6ZKO+B
         GMlw==
X-Forwarded-Encrypted: i=1; AL+hErH/7pmfHhi0rqIc9GjtDh+YTFRTQfVTf3YAVxB9eW59v/8yECRLgTQrCRoqPsil1tYccIOZ7f5DokrmcWORTkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9gUC2YkrdGCfv6HgcmrSE8Ptd3kTyNxKo+Hg4wD7hEars+LLG
	MKVfuxfGUuoUM3Q+LAdEAxpWcSU/G5qbrUmnv+YQOKpWupyoaDdiWR/JJ4rPVofhhNF1uGySYhW
	LKgKH7Uo8BOIYJXDQm4dcHOS290ssQHQQ8xOInIvcSJ+grgFBgpk3wKuktG7k2uiiWHWf72w=
X-Gm-Gg: AZFdTZeDDNZkD1ufAmc9/SKufwnxddKq/+Kmb2hR8oDReH+B+92p81otIWt22/OGKIs
	Nxtf57bX+xjZiL5WBKxjrzo1NfK1HJ4X4qkLQqDOXU/PXwvE+/OEhP8eaQfyp1SPO7j6jm+huBd
	2dM7LEpiR1v3+vYYneIdGphaVaxgnRwsF90yE8m/TAH1KHmui7wlQF/TGi81PfAN9h2vt0pLcnJ
	wQWc6sRHjvY55vi5ICg36Pxdli+C3FEAeIcj0hN+sCHPR9Qn8bgoADJhElFx0J+1lR+nksu1h+l
	0zP4dpYYLiGe7E7LFD2xNKcBKz+9wyPF5MS8XYgqVdlHBZUJK3sjz2rFOE13kZsHKdaw0IjLkvh
	/c6yEOYHOT5WWhPOt1hvbkBT5YKLze73iLOp+PJM1AuqdLzi6U+fYpwiifNSN79p6vTiamtLL6T
	YgVFEW6IOMoZdoJpo=
X-Received: by 2002:a05:6a00:a21e:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f274e26536mr7095110b3a.35.1798097851298;
        Wed, 23 Dec 2026 23:37:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a21e:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f274e26536mr7095091b3a.35.1798097850852;
        Wed, 23 Dec 2026 23:37:30 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm12603126b3a.34.2026.12.23.23.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:37:30 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:37:19 +0800
Subject: [PATCH v2 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097842; l=1971;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=VdhkJlp0Y7g0jTLAdIgrqHSKiUffnyg54gpo9s5CTnE=;
 b=w+Toab4nVwr0RpBq/abRXdQoZSCpPyk4UAwb+ZVr8PN5l93bYu94Qc9hNDux6CdLlWiMvUKxZ
 CTHjII3GYTqA0Hk4K6+nRmOp9YdEB7si+pWStnvkHvCAhIuWIk2CrC8
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: ft90FbTgBth21h978geQkJ9cDAdjD8JN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX4lLiJ4diQ6hd
 Fzvu7yrRSj7snNZZakwEiYNFFvrMHnW/Z/5VG9mBiNKBjJJ3gK8s2sVgLBY9nXuFBmObMnwsTv5
 irxvd0xdg/gkgbFfj4GxzQXSQuhMy90a6GiLLrTTWH9pfJ4/XSp+BDpSMRqcJEpUqq7dYVjJdCX
 vsIXVFjExD+hFUKk65dfhIrFoQCt19KRN1YiWpFxQo3Mvp8ym0uWo4fA8YiN9jPtj3fMSHdyRw6
 Zj1iALYsfqB4pTtPWElQXPgKZ2I1EVIdGsRLN94DNjHNukv67840Z2ocSuU4tePdHy2EUFUL/q3
 wQJQ6fp8O786am1g+93TQZxDXmfMlqLLqqiLABpyAlGdHLHq3kLrPIsZ1Zd818f0YJPL73iy5TT
 OhdtngAC+p9ehiwrxr/XwTrKpDljNLK+qm8n66MmNBy6C3Fz5ZXBgpk/Oh6hPlz/oqnQowaeZEb
 8PQg6nIQBlHUZ3w6dlg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2ccbbc cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX5AIOk7l3pqX4
 KoVvtSSE4I4ZOLouOw4zTptfSqu1ghQ89bLrGKOMG+szaIok1lyStegQlUi7tMx7lvq6NwR9j2p
 bsgDVgpLfysl1a0GINriVRCva8TN7jw=
X-Proofpoint-GUID: ft90FbTgBth21h978geQkJ9cDAdjD8JN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029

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

