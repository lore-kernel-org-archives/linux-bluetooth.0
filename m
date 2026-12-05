Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435990;
	b=jXuw5rI2FZv3hUPoz3cofMLXGS8UYDA61IyeQ6PjDg2Fp6t25Mr64ppvto/rkDImAE9s
	 a1cS/NI0QZAXftgVhnokrV2iORx6JcMJL2KRbtGVyMnpYxEAv7bjFXW7D52ABgYVurWLN
	 8lvIFJCyH1ShnCV9H842l6L/VleYupZXICgmR0J/+BhVpGJ1n9a6BctCGM8wgb2tkITW2
	 9dABi7TkKC7XYMFBRnn9T6YBfpNrUden8heFFNncDcVkwomoCBD2bB57Lkbue/iCq6RsN
	 lKWlFYu1yPu1wZJPxB7yGHMJOQ8n1qdzPgrW/ygjSyT5W7LLnKGlTdSQ6thrJOoQ5Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435990;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sZhlx3VwcHmljwH0DBqFgbWbXLI3Bh6yIt3P91DL6F8=;
	b=SrGPYmqq4vS4lRCh12DY031FqCiSzTJ/yEkOtVDz3GTyXABPZ3TjyHfgjdPD8N0GRv1X
	 2/pOV0BMdSzON50yTOMia1/PSSA9TLj+mMezf3B+mbnkMuWXKNOa1d6w4mW0yoYPF7f7q
	 MntW5ulP8oeRBN/IWW0Awvj1Mw7QTiVrvzbjNtsQCVyrryi/5nXXUGoGRwRaw5e0dEWsZ
	 3K4e8AueuTspnZFahIkigcwSgAHel931wx0K17ue4Th3+lCW3H2u0PWDmEcmc7WDbTyoO
	 cFp2tjt8AZgV76ojX3or5WMvHwVFeq/wk5zBec/+FsDk82bF5nCIhhE79NqwcFSWaaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AS1ILSRy;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5509C606A32D;
	Sat,  5 Dec 2026 01:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5509C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AS1ILSRy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=sZhlx3VwcHmljwH0DBqFgbWbXLI3Bh6yIt
	3P91DL6F8=; b=AS1ILSRy7pS8fm1iPyDrYvTmnqZKqY5a/HJn9IkTBP4cgDOkxj
	c7uTeqzeroyA31t6cezOVoRkDHtGJNNZw/zCKr4ptdLYUAVT7A/MWvtJb2A06FLe
	81nyW+pSx+LS3KY3vHBtUz1KlQ8nIZM1sJFMpaBpyEjJeZATy1faDcAhA=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.178.189])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXlTkRcBNrG9wsAQ--.5777S4;
	Sat, 05 Dec 2026 09:59:48 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: hci_qca: add WCN7861
Date: Sat,  5 Dec 2026 09:59:45 +0800
Message-ID: <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAXlTkRcBNrG9wsAQ--.5777S4
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw18WrW8Xw1fKw48GFyUWrg_yoW8JFWxpF
	ZrXFW5ZFyvgF1YyF4DZ3yIvFW8Zr1a9rWjkw1DA3s8Ar95GFZa9a4rK34SkF1UurWrWF4a
	yF98XryfXFn0grDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmmb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280
	aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxw
	CY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_KwCF04k20xvY0x0EwIxGrwCFx2IqxVCF
	s4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r
	1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWU
	JVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r
	1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1U
	YxBIdaVFxhVjvjDU0xZFpf9x07j4KZJUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2sR+6J5sgAXsj

WCN7861 is a UART-attached controller that uses the same setup and
firmware download sequence as the WCN7850.  It ships its own firmware
images and PMU rails, so boards describe it with a dedicated compatible;
without a match entry the serdev driver never probes and the controller
stays unconfigured.

Reuse qca_soc_data_wcn7850 for it.  The firmware files are taken from the
firmware-name property in the device tree, which boards already provide,
so no new soc_type is required here.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/bluetooth/hci_qca.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 158f294c18902..2482d9026bc4e 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2830,6 +2830,7 @@ static const struct of_device_id qca_bluetooth_of_match[] = {
 	{ .compatible = "qcom,wcn6750-bt", .data = &qca_soc_data_wcn6750},
 	{ .compatible = "qcom,wcn6855-bt", .data = &qca_soc_data_wcn6855},
 	{ .compatible = "qcom,wcn7850-bt", .data = &qca_soc_data_wcn7850},
+	{ .compatible = "qcom,wcn7861-bt", .data = &qca_soc_data_wcn7850},
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qca_bluetooth_of_match);
-- 
2.53.0

