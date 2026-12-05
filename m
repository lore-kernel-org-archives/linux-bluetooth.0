Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446855;
	b=Bym17bFwnLm8MwQUjy5jf2uixfzC2vRJm8VvMEtkiFkn6FqF5xKOTXRU3dSTscndUFIy
	 bZe4766g60INYejJygYww62RQBBOfD8emD+bKaxa3Agps1fCfD7veOsuzRvGlPxclgnDX
	 IrScMe9+qdqRRELk2hZaN7TUL8Y1M3QqawZlefxm110KI6D+/njeAa27MCzE4jfDGuDVC
	 7Ldl2W42BlUBuT0/ZvoKnNlJd2WVcdThrMArWGRDQVMUHU4M/gQXk3RY+z73beY1eF+Yi
	 jfpLWS8fEhNP5YgeSTgVqBsMiurHfJTr5BsAPnw6fO1cWtsQUbvF1yjY+gHYEKqepPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446855;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/hg3qTk2YGlfLjPhubGyF1uA74jsHrDqoOq251v0na4=;
	b=I9SIqRPv/f+1ts69d1zdnjo1cPeITpqULuHviICfTjUsTmMw9ZIYCWOo2kjMIPazXxa9
	 LW2hdHAulXGlgDwg0qKlCsz2AGl6S3AwalrlK1GTOhBMSpmqAldX4eDVsHoyLUtd4T55q
	 yv48bRH9+CWZdoQZRsIH+4EIu2OzQ6CFzOEVShaWKtqqL7K9JWTfLdXzXpKG2E1f9eboh
	 lI/q0QZKQABCeQO7JADJzCinU2RDRmhyIhVGnVB1UkffNNLzHF65IbAKZ4QlHAsKBAIjD
	 8xH44cA1W+JigikulgzY0LteCAN/rLE8rj3/3t+wBQ8Y75VTpoabBgv4zUuZCl3c1tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SuvD0UtI;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C012606A322;
	Sat,  5 Dec 2026 05:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C012606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SuvD0UtI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=/hg3qTk2YG
	lfLjPhubGyF1uA74jsHrDqoOq251v0na4=; b=SuvD0UtINV7m62TMf8v4WHDOOr
	HUhLEkSxrgmK12YfjOXPdwWotwm9x+QnXe3WJdw+cdKjp1R2URU6VUOWt5YcwVAf
	5r/BwkV5XJ7MrKZqpyFP9shx3osTk8aGB2n4DW5N+c/8ZNoTt4f/CmigZi0sNpXK
	M0qH5zxG2DGhBytUI=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.178.189])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn8kaAmhNr9G4tAQ--.2324S2;
	Sat, 05 Dec 2026 13:00:48 +0800 (CST)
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
Subject: [PATCH v2 0/2] Bluetooth: qca: add WCN7861 support
Date: Sat,  5 Dec 2026 13:00:46 +0800
Message-ID: <20261205050048.2994538-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBn8kaAmhNr9G4tAQ--.2324S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uw13AF4DWF15CF1rWFy5CFg_yoW8Ww1xpr
	4qqFnxGr4kJry29wn7Aa1xArWrZFsavFyUCF90qFyrCas5WF9Iqryay3WrXr17CrnYv3WS
	9F48X343KFn0kaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8fHUDUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2sR+6J5sgAfsr

WCN7861 is a UART-attached Bluetooth controller that speaks the same
protocol as the WCN7850 but ships its own firmware and PMU rails.  Boards
therefore describe it with a dedicated compatible instead of reusing
qcom,wcn7850-bt.

1/2 adds the binding for that compatible, so board devicetrees validate
and the regulator requirements are checked instead of being skipped as
unmatched.  2/2 adds the matching entry to hci_qca and reuses
qca_soc_data_wcn7850; the firmware file names come from the device tree,
so no separate soc_type is needed.

Changes in v2:
- 1/2: the example uses max-speed = <3200000>, which hci_qca maps to
  QCA_BAUDRATE_3200000.  <8000000> has no entry in qca_baudrate and is
  programmed into the controller as 115200.
- 1/2: drop the local firmware-name node, already provided by
  qcom,bluetooth-common.yaml.
- 1/2: drop the top-level description, which described the schema split
  rather than the hardware.
- 1/2: the subject prefix follows the binding directory.
- 2/2: unchanged.

Qianhui Xu (2):
  dt-bindings: bluetooth: qcom,wcn7861-bt: add binding
  Bluetooth: hci_qca: add WCN7861

 .../net/bluetooth/qcom,wcn7861-bt.yaml        | 72 +++++++++++++++++++
 drivers/bluetooth/hci_qca.c                   |  1 +
 2 files changed, 73 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml

---
*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the checks quoted in the commit messages; the design decisions
and any errors are the author's.

-- 
2.53.0

