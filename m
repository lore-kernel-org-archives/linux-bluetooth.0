Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104486;
	b=XQkqSVgMcC5cg4RH47GUP5ALUJWXUM7tgDVA/8vntFP6yKMPLj1Juzb/oWovEK0Cprwa
	 DNgV1UocGS9maqlGRdRcuFDTRW0UWVK73uDXYU9BNqKPHTxJMOypEjjE7aPbE8vNlb4Fm
	 mNdZT2yZWCRFSZVef5UqlBEbHCjU/DqyWGysaRGDoocr8/dN+hp1wsCr0xRdJCB8RwviM
	 THmTD4d2YInAw518t4upH/vEOCp3TpNvz5cICDLjqm8wjOzBhwE5mAmqx3W1EQOijfWZH
	 XukvRjIbBZBPn/OyQbYVWfHYcgvZP8xIpXxF8q6yXYrBA1rVbsrlwIhB/gFfTa0WxtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aO1zUGG+VkNyFW8eVQKTGNsNLuQf7onUpOsFbH0QaDs=;
	b=AoUQz4ooMSx2KJWKeoGyyo3rafMX7pIUJUq/aPCDH8wEWgkWMk8FS4zEBmk1HNsN8Mfp
	 QbiDC2ShozlXg9mgrHIyxUn4sfdMnjEmoRizgBbAxdmGJ1hsYtIYrIQb6SrKJZ9obUkqx
	 Zde6847pUfcg6bknqSKF2s0rCkiItTcRKaX1oJCaXkaeoXTp7cISXwyiwcIbpvt1kjn+J
	 C7GoOvIUcsfiH8xigZ7SwYQrWuXMRPuH/evo0+pqn5rauS4qPdoCkZnr+WLp59LDo8xkI
	 n77JzEjWW/+jhN07E6J1Btnr/mN2zsvgQcnJ2OntViUU0NnvA35qe1RaMYs5kMBed0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3X3wKVm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HzQWolDp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE08606A339
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 09:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE08606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3X3wKVm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HzQWolDp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93HIx3249649
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 09:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aO1zUGG+VkNyFW8eVQKTGNsNLuQf7onUpOsFbH0QaDs=; b=i3X3wKVmaylwMx7T
	CPbUyVsvFbnRiv1NeWsVpHPBCKMPnR8Xp1PLaa530OOCSlrpla7f43OlcIhOTkjd
	TpmkJhS6jeeWluxqObqcFETr8rl+WbizlOc8QPRgvgO7gl8qnGLTHr2ZlEwKOaW8
	87s0AXxHFefQp75Y53sC8OiCF4umCmXW6qTrvXppA5bZAPbC6EgGT0KNl288K0Iw
	8GVp0hsPqrF8bdF6Tnjxr3vl4j58/LjZsYI2q+Zj9JDQknSvloRaZ2wil1dWUUiM
	CDqZXJ5gxrkvRO/+h3KEGuLIrSAXMWdOSpYFGB1xKpb22IVKPNf0dseSQ4nsKWA6
	SxYmUA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4buqp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 09:28:05 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso4843029eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798104485; x=1798709285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aO1zUGG+VkNyFW8eVQKTGNsNLuQf7onUpOsFbH0QaDs=;
        b=HzQWolDpZRSF3eOZ0SCbvaVpIw2nP7NaFu49z5OPxSf8s7rFQdJnBh4Yb0t4+KngY0
         lN+MztC0V3EbTnK6AJaowXeREcFaw6DUlVXe+8IrZttst71x3QEzfX8zQpRlG6b2S8O+
         +k+5K9UOPb0MtsPyPT5RVCqfqCgvYxM0/8PXcC/a7wkVQZ5vEHQUAQq4NfZ4RETNyTDw
         1VmfNODOrXHVm/2hMRLvvfqH8wQtcxCwf99FSVpFSF7xWEHkG41uMP+wycwNvNa5nfDB
         GVIjdaEyDg/GPCoE9ZyRC9DZGfKb0j9E5pKKaJ9Tqcle/PpBF8suwzlPrpg00QI4ek2n
         f9kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104485; x=1798709285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aO1zUGG+VkNyFW8eVQKTGNsNLuQf7onUpOsFbH0QaDs=;
        b=r97TMu5y7SHZqHnU7cWSY4X3OJ0xR/lTvscJZUS6zzNYEdr2n1L+19UbLfjROnpShU
         oKcxFQWrPukxcZoRpNRic+lwXshpf9OtvByOyTiCIr31cXfG+naSAxVH725xvDaOWJKT
         gnALwQxukw0HHWDasSjIztwpem6ML83vkqLgIVbkr/CYTV6tDJe1BbrWTGn3X8LmH4yA
         Nn+uowwtx8RknjH4kc6z4wXrx+2EK8KDyYF1ikRsvzE+b9EuLXVn32vuKJ8JGam5faEn
         zAHrxMQC+KRvyuI1GhftUR3w/P+TJUs1Sp3oW9AfRYITGfk7dH4R39I8pgo+HSMmlhpG
         /fdw==
X-Forwarded-Encrypted: i=1; AL+hErFS53pIOrhfRtFfm17/16kFHtKTkgWx1xH1/FJLijoPWBFTZJngR9WhXJz/ffN/Nz0FvrJeJ/fYtWb3CkuQWu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1IujMtWvKr5p4KMQf7B1hysyr3VmnJ2NFNDtxGBoX9a3eHRl0
	1Y45skBXeUCGu17UHyNqNEV6djp2pbFHXYcjsfgX5Mg5ytlWAf2arg/3kKB2ItgPpvFPGvmwZqc
	BukRPlA5N4ZF55zO9a+oXVm1+NRwI+MqoI0NuM7htyCktc8/dkb157UzHL8yQfwHeqrt8N7U=
X-Gm-Gg: AZFdTZfOqmdYnSuJScdIe7lp8WJiajCy3OQysBLb+bDnbZ4SWodEXo0+4QNt1bdAlkv
	x0eNwhZNYH9tDYg2lX5MrMjuvltKvGEHvyUaXD5oVQKKFHi8H9CwVYpL/ExjcnZFKCHK2+sgA64
	a8O7QYCwOxorMyEwAJIpEmdr/XhnGG++MFATfYjCJaKen0qDZFWNIgzywGIgzNzCV9ovEyOYK9u
	XvE/7klcVNhMjlS7Lz7XwTp64ijZEFSTTiyE3sB3uS6FnDSrVetyYLnm5xKdKye8wVYtbckT5F6
	GEcBSCXcaFAYKUZX69SjqoUTUsmYDry6Lh+/Hu3YA9o/PQLKizPAik8GO1TelwE1mJfhQB3N2ZR
	TbyRE/U+R3U0Xn1gSYUh6knZbZkyc5L9bnGJVWfhe8g8ySAzTIRzDQ+Xpq+9oZAawCWNsZRZQnN
	TwErt8pdYQxROyCsY=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr3389507eec.23.1798104484578;
        Thu, 24 Dec 2026 01:28:04 -0800 (PST)
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr3389474eec.23.1798104484025;
        Thu, 24 Dec 2026 01:28:04 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm48560109eec.21.2026.12.24.01.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:28:03 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:27:54 +0800
Subject: [PATCH v4 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v4-1-a83e8662037d@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104476; l=1927;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=mdP5y+9Rae//Yq7dKCVtu9ZyaQhoSIHoqsNA1leW0rE=;
 b=Wzhrjovko83PunkWA31Cy5R8qT2EzoRdeqGxYerVnYzKz8IbXU/JQCGauA5JuSdmhrjF8V6sv
 dLvlLN9W6UGDXZ6ORMZV1N+JEJSg3ZsIltH+1LeO2I+TV/dOhlYmXoR
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: jrVYVdOFPfl489OArcXWVRtRS9wCotXl
X-Proofpoint-GUID: jrVYVdOFPfl489OArcXWVRtRS9wCotXl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX0SsRpQ0gmhxr
 xGtI5tItwmr889xG9KAJKA9GIYiXqx8q+Jy3R+C0CxeoEnDl2dbWDuMuCb3ozOfNgJNpVvNUz5g
 X6s5Wx6mwKJwwcA1J68s4lKavIo7ZsY=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2ce5a5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX485O8R31QjV+
 Cz05NzfDtSJWfiqIQOyYUqJxKJ7cxS5/S2iH6MNswQ8+QuzVgEHfiSTODy0BEtvdUV9McpaRQ4n
 +jxk25l+azlKPoTsC4T9heKoFnpUpo88wYk2n0JIJZFYVQtoIv1lsS0DeogT7GkY1Hb4O/DbGs/
 AkNTZJUYFuMD04E9/A7km8OPGFn882G/gS8JnNxkR41sxiDOoMw702zYCM956AxgCC1AF9ZWxrs
 XEmzrUtVx4xbnsoqJ/Kud1KMthlE13hS+ZBmJ7Bb+eiRt3DuoLdbgDE4Eq9cC/mFcv3PP/e/ie+
 lC7VQxE+WznzO3jQpwqQDvx+aqi/jh/htjKghrzngXeKQi/slrktzArQflDMcFJEv+m9KfiidCh
 CywU9cGun12oCmtwiSzqwzbrC8rrU50wVJE8VjK2jAz/Dzdm+WUHP8ytYD4WRAEBgifWdIK64vV
 clo1s3J2dGmEFUPp6Bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240037

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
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

