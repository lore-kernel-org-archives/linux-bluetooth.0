Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164592;
	b=LszgwYqkZPM2OQmWtyG6nLvmr4ICwFLqfSdOEUNzuJLCW64gwcCVw/3L08k26HrzflH8
	 7cu2j5U5qeWGO82+2qUQLncY7nGt8Hfb5mK3N4gUT4/1Z0S31xeZjJq5GT+3JG1jtqF8g
	 p2cTWkJVY818pTS3Lvp3crIePwMnLYESTDJ2+r8vzGDLthLVwTRxFl9D+VAlxMctjz01Q
	 5s56ruIbZD8yjKXU0cGklA+nolEma2bi9LcwtSUHVTq9lgBuqb5/f9hDuoJjf24UboAkG
	 qhF5DGuW4KpcpCW9Nj43+dDqhOoCRSidADW4FyrRLkId6+Pkk9PtM0/RhKhSFoK6iYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
	b=FAbc0OqL5i+tfAXeTXAx7HAg6HVrV30Q6JUIKPjBXfVMBDqKdCbIzIbTI9OhFyaBI5hW
	 flYZRddvIKJyQUzBGr324mTLBR4mK+37HrD7vRgax0P4pU4Cq4n2ihDhiqn5SDulswFL9
	 1Sq9HT2OezOCR8MflaiPdmFtJywx9/upx5bAHIZiXNk7XTBFftZg9KJdqlyG3+DpeodgJ
	 WAX5JXBaIjZpSieS7KIP9N9JAYY318lAVN1Zbi8pQ2xyKTeTMYUaaG0CmVak9KqFOXJ3c
	 FRZltZw2/giMZx3fBfx7c7/uFlmItUE6AA9RA2QUwi6pKZxrGgcE/WELEWpka5ny1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPaKrwB1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ks8F6Roi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BB9606A324
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 02:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BB9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPaKrwB1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ks8F6Roi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RHhS1641311
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 02:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=; b=EPaKrwB1vaXFzDq7
	CEp5E3kpnI7t8CFbCHV6sQ2qUrvBEwPgtH4xDP52vmBw66aAkAYNZqDlzhW6nuVO
	Hdxmk3Jzubr7h7fSJJXPSa1RJAXXJ649TJrCBVRRFenjxH7LptEimkafMY01RZ6Y
	EALffQRgtAuS4easQt9Ca2RNbV5HcT1N7XWHqnrw2z2rCfsoK0u7vRVFZe4nKBJr
	YaRFZ7gzFTgt9wBbBdYZOkqWquCC970gxIDuPY8doBL4delu7JZpyIlSm95aP5AN
	W3q1fhWx3Rt6yG78DDIdD4REEc3smFqU/vakICQtbcLLeZnilXCUNP5/Ah9UUSTa
	Dp/X2A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfgv1g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 02:09:50 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso5967090eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 18:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798164590; x=1798769390; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
        b=ks8F6Roi0DlK6/GjFT80tOtAbGdAx+C5H9hHkenRoXrv0pR1ftkX+mf0E6L0pRbs6M
         ZDeMFHkIlDPzSaZNRP0p1PXH/1pCiIGBchAAS9n5RsHQdP21+RhiThOBl8d/R/Ne2EoH
         qEZZfJsoEdSqHwaghiBlBD1OtJbQlJzUUmCwaEyRFq2ZPcUOf/Ues2trsJ3n57v4Bz1Y
         yfKNZWlDFTf7vFe25Nln0BHqXlhEXwLa/7faXMnmh7WSm/IuJojltkmUriXm6R3osB2f
         f/HG2MNWSRUZVAA1eNmCWUXWSbGhQd1v/axIGgfz0RDQ9h4+crLBUpbHpYMFZIye46mP
         wrDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164590; x=1798769390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
        b=giBYbdappASgkMM9DdN0lE/hE8D7o7R9KJePwHbaucI6+CeAv8E5oXfKemvh5Ckytl
         1PkRNTooe+RALzbL69AYT6bxzdlfAp8s/Cv3x1nnO2iclyz5XZb25gtwmXNEU2e5tLOx
         nnGSWAF/TfPCt38J/1vVbMGTUZRjFKpLhqCY9JMdpGTQlG7UWi2S+ptzyblZ9hlJHxpD
         O8hNZKgphvxCJ55ZEg0YEoaVqVFGrl9d8Dn4T5zbsgyeDWUEUJji38O8Y3bQ+mjVd4in
         qtgvvrIno5xqrHhnVlQdoMcZuFBQW9wj9Vzebs4ZmfQGHQDryIZ9r39L0+5t6kyIXLdz
         tLDQ==
X-Forwarded-Encrypted: i=1; AL+hErHEFMJtVabCv/XJULZAM/NcxsPxMQKsHLZMvItbBdbbC5fl71l0yELQ6FVvFR/XWUMC34AI1NcibpvJwSCUzUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFzDp3YHp57up10cPoi+VYT/L0mWRgfOwiTqFpvdB6YEF0mgHk
	F7pRAauOjCAtiLa2+CNXRTS6lp9fBwLXN90wWF76rucp9XeeBGbr7mMQE8SArO5yE5tAwU5rjCG
	aoFrTIWETPfmYrm8++ylltFHQw5cCW23NnhlxyXIfP05tLJjZLU//WRgxrd/NG+VN6EC2qBehyn
	XTbKQ=
X-Gm-Gg: AZFdTZehdS636QLL9VQWDT1c/YqVu3skTjyyJc5vM/r7vqeS0SERMsSw5LQvR3EhWi9
	XSR56qGTxsd+s1TZpVIcbQkL0FIwu7o6wTGWYS5wXR23yRuISuzRHO+1Ojxo8b883E/0R/+3inS
	ZVVEPhEjT4n0x4HVyTJr+3BPimRGbSbtsSCX4VJ7BqsdcxkCznveZhlIW2+eI30juYQwdI3IN8F
	CpcmN44wQMju5X6riNPly1LXq91kWLGntvsV3DwOOxH8i3Wia6KVcZbnL43YxnQrNNTumD+KMf/
	+3uY45OndLEn2hNeULnQ1B3fLVT5ksrTZF5fPY5v10UM7B2i2iMUnDR9E6BajrQlpybvSl3Ve9B
	MLiZx2BYx5lIjUkPKlxzj/eu5Dm/tvBlzsL6s9vRby5Rkd53mcY38S4RfZwbC8w2oN6oA7ywmIX
	crsJElXSO9r/kYIYY=
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr13114001eec.6.1798164590346;
        Thu, 24 Dec 2026 18:09:50 -0800 (PST)
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr13113961eec.6.1798164589820;
        Thu, 24 Dec 2026 18:09:49 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32218520eec.15.2026.12.24.18.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:09:49 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 10:09:39 +0800
Subject: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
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
Message-Id: <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798164582; l=3295;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=cjBncan6Rmn8E3GQVIEHhE0aqy2Zm0TgGIIXzcQveO0=;
 b=7v/c3v78alwZ8fOv9tnof0cMe82kiN/Lg26FCkFOAtzwuRsqsqW7Xugp+ljAHRNBj1ELwEbYd
 HsCCh6tTVCdCxY06m1CZ3gLUx/suaiLtJl+Hiwz5vKLNCJkFo40Vj0x
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfXyymujaWaQwcg
 kOR2DeorOpOn0zPVxNvwJzVlCM6EIncfNnY20Es5ZOU8CmkHQ31t1fmrOgjHpLAs5hjVC29bMNv
 vDG0GfX67z9qDs0k2cVK2tW4YD1plJU=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2dd06f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=Tc3qbz3iXjX6gwzfbYIA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: ZgHzVQUixn_G6lxxFmxpEcG1mgpX7iJp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX5YZwRXiFqBCd
 OjJfvkmiCQZCk3QboI1Ztxclpqhs57MX57vsFoIVzFkEF0b1LcXnUOjJdkqFzAG4wiUteE+oubn
 m0xpmWR6IFnt80ZAayhd5WOpoJ6adioR3urOQCUfpfHZmQBkvJu7cGTzwIl+y0aCbOiAwAG4Y6W
 JB5sfuJ5ezKAq4rXYyP9NysmXvP68sJZ+e5ehzJnF78Mvmpnkb/RVnZI8vS6aTU66vQz2uUKBLd
 4NB1PN8sp5nMWD0MReig9e3GF+Gg6ucfd3Bxa5bY+lr7VG41NtK55PwQEJayK+WmuIWekIbB/OS
 2mWCQ4L7dbH9gxT9KAYcOsFlbyhkOAVGspsfY768mXy2T+C1j/9yBFe6sz7PuLEwFKb0il5+COC
 jEr0nBBXGpRhIVX8b2U0ryuw4tYCCdNCkeOJt6mBmJLm8DJMSpfnOj7vDft7IvjqN+BJn7CU6OG
 +hRJuK5iWCX/lfgBaGw==
X-Proofpoint-ORIG-GUID: ZgHzVQUixn_G6lxxFmxpEcG1mgpX7iJp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250008

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..67b0f247a7ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,40 @@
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
+        };
+    };
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..67b0f247a7ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,40 @@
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
+        };
+    };

-- 
2.43.0

