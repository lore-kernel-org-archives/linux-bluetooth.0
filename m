Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468346;
	b=f+a9ujUXzPwfrjJbrgu0hXZCGWa3+8+k+NntvO6dqJ4sFlLYkgYBjgnewNrcNtHHUSGS
	 Fr//BDjZEi3jZbuX4wmphAtA+HAJn4trhrjMmS7oWr4W7P/vyXEaKmbs4VhBw1gYSEN89
	 YMQS4gdme7L90G5rLmv2cz0LMmIx8viitp1p7pbR1uait41Yw2HwpWE93wgNFVIgmqpCa
	 JxUJJxGpRIFUN1sVEBzo/V+uD5R/1eI1INJ62h9mnZ7n1jQqgZGrKATNcCiwR63bRj+Q8
	 4MKSf2ubbswjvUJ4zEs8i8DdQi+xOMk+E2NLhO5KM88XHhDCv0LUrYZa40eCNAxAsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468346;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=l52uej+DtdGyc68rd8rcU1NQE4qWlX9sBXnbUFfBDxQ=;
	b=Lc+9MXFCld0nwh9NRUl3VN6DPw0xVi4RDIUNW7xY4ihrF77eaKAWntAQ08q2I1deBwEW
	 hUVQLOtUz7vnlNnKINNShfJJKTU3tgL3aQIF+QgMtziitqHp6xwvqZlEz4v6ZoL7fhari
	 Tk91RdAj9p0j0vyaR93Y5h5mv1B7H1nChNIl+sefk1j4jd18745RBOB2dx36UwmxbiC+S
	 TOe+K6Om9PTLggwxiLIDT7hL6y0czjjkppbibFk41ZUOiPF+fYo4QOjVVp5Ol/5J8YoHp
	 zv6TiWeNUQl/KoArCNsz14AIdTzJbF+qPmpSZXUTzJWfHa+rqarmLGgT1x3zHbM02VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Mte4lyPP;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADBBE606A31D;
	Thu, 17 Dec 2026 00:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Mte4lyPP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=l52uej+Dtd
	Gyc68rd8rcU1NQE4qWlX9sBXnbUFfBDxQ=; b=Mte4lyPPdYJatqzoE4/UXRlR43
	7dpsIucVEB7KYLDrrm3nOCeloHG5F7PLZdo2G6iAnPtu3C7tHfBxYkoYqW7RKoMe
	OXKR/L+gYpPzumnTJi3g2HoRHL7Pxdx3vRypA7pK2Cx2C4TIJMjbwjI46KWykNvi
	paYRtDD5Fih2MEOtw=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn1CipMCNrdDZwAQ--.1191S2;
	Thu, 17 Dec 2026 08:45:35 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
	Rocky Liao <quic_rjliao@quicinc.com>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback
Date: Thu, 17 Dec 2026 08:45:29 +0800
Message-ID: <20261217004529.1011194-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgBn1CipMCNrdDZwAQ--.1191S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCr1xWr1ftF4rXry8Xr17Awb_yoW5XrW5pF
	W5JFs5urW8Kr12q3y2ya10kayrX395urW5uryUJ34fZF90gFs2qFWUKwn5AF15CFZ7JFW3
	KFWjqry3tFn5C3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9mb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kI
	c2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_twCF04k20xvY0x0EwIxGrwCFx2
	IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v2
	6r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67
	AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IY
	s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr
	0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jwiSdUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREDB2shzaVpSwAvs7

WCN7861 runs the WCN7850 UART protocol and needs the same regulators, so
boards list it as a fallback pair.  The fallback is usable: with the
required firmware-name the driver loads the given NVM and rampatch files
instead of the WCN7850 defaults, the same way QCA6698 boards use
firmware-name with the WCN6855 compatible today (86029c6025292).

firmware-name is mandatory for that pair: without it the driver loads
the WCN7850 default firmware images.  Two entries are required because
the driver reads firmware-name as an array of two strings and falls back
to the WCN7850 rampatch when only one is given.  File names are bare
because the driver prepends "qca/" to each one.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../net/bluetooth/qcom,wcn7850-bt.yaml        | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line and checked every claim against the tree; the
design decisions and any errors are the author's.

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
index 8108ef83e99b9..ad811ed28c4f4 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/net/bluetooth/qcom,wcn7850-bt.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm WCN7850 Bluetooth
+title: Qualcomm WCN7850 and WCN7861 Bluetooth
 
 maintainers:
   - Bartosz Golaszewski <brgl@bgdev.pl>
@@ -13,8 +13,14 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,wcn7850-bt
+    oneOf:
+      - items:
+          - enum:
+              - qcom,wcn7861-bt
+          - const: qcom,wcn7850-bt
+
+      - enum:
+          - qcom,wcn7850-bt
 
   enable-gpios:
     maxItems: 1
@@ -73,6 +79,17 @@ allOf:
   - $ref: bluetooth-controller.yaml#
   - $ref: qcom,bluetooth-common.yaml
   - $ref: /schemas/serial/serial-peripheral-props.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,wcn7861-bt
+    then:
+      properties:
+        firmware-name:
+          minItems: 2
+      required:
+        - firmware-name
 
 unevaluatedProperties: false
 
@@ -80,8 +97,9 @@ examples:
   - |
     serial {
         bluetooth {
-            compatible = "qcom,wcn7850-bt";
+            compatible = "qcom,wcn7861-bt", "qcom,wcn7850-bt";
 
+            firmware-name = "nvm.bin", "rampatch.bin";
             max-speed = <3200000>;
             vddaon-supply = <&vreg_pmu_aon_0p59>;
             vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-- 
2.53.0

