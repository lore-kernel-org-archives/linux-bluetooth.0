Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395113;
	b=K+r8iPoEDp7ceRorKxAp5NaL5+GFodIZ3g+DeO/v0ofYLUXZSkmoe03UIx9tG0bLfpTs
	 5sUVIb9wBU9QAr79U9qvs87Ux4NFdaUN0bx/YnxFV/Eq4baOgXp0eDMY2pHbtVx7KMc/R
	 wGOTsmbaiWKZWwrm0j2BZusGqtR5z5s4xs1iUN3iL6nu0NHM3roiS3SKqJTvciTZaBt5T
	 4nBRidP3QBhEMXY4uF3V7WooLaHUilTOMoFJffkmoFcOpxUvdPldX2JOCafdpm+uh6NsK
	 STY/GqSy/iBJSlsQ+TwWO9UN6ZoNjAlkzFwX2fh7T3bW5iRfweldWYD8fFSD0lbAVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395113;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fo2BNcLgRp0JDryO8Gwj716XBP0RKXnZCR5380iBSKw=;
	b=QIbooXDwKPjtPDfZ3RAQwSZ8lEY0KHYQQl7RQC/yigPd+Q1qM2BDXW45ZdLpBsWFLlhM
	 yNwPoqJ6UnJnG1tUmVfvutUuUV493Smvu49EVSGxf9nqtVyOaqxvSLxxJac+F/boDD/PU
	 8kt1HPawY551ZK0Czjaf9sazX5gyoTLzyMM6F/mZ+ocGLIoHTOLRJHngdgioLOcUmPocl
	 p53d5dPirdgt2WRd25y/piufyWvHypTVDudFoUVB9kby5X97hVEAHK0gHR34188JGm6vg
	 rY0MnFeme2u9h59kjwXC9qt9Cu3M/VDbJSwbqk3KsbKn/KcEIBOHCfpjLWbZtZhGLmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oSDmS+hK;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E142C606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 04:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E142C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oSDmS+hK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=fo2BNcLgRp0JDryO8Gwj7
	16XBP0RKXnZCR5380iBSKw=; b=oSDmS+hKiE9vFEjVi+jzOKeCQG26JrPvSiv/o
	0jExdLRyBK9EtBy+Ge2qJrMhKndNz8N2JiCNs0Y9BFQnTlvjB/9tMLRQ+JnLjBtJ
	T9gBRKD+Wavf4s2WPBVS+KPZYkKaJ/KQf0gZnYNGConiK9kYRpJKYi7d+39ONSEH
	lRJQVU=
Received: from [127.0.1.1] (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn1SmmEiJrAzhrAQ--.253S2;
	Wed, 16 Dec 2026 12:25:10 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Subject:
 Re: [v4] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback
Date: Wed, 16 Dec 2026 12:25:10 +0800
Message-ID: <179739511004.3586291.7152947429855740453@mail.ustc.edu.cn>
In-Reply-To:
 <CABBYNZKHtV2cmnQLw=JUZQf9FVt2d3sBQp79J3kcxBja3RP2Ow@mail.gmail.com>
References: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn>
 <CABBYNZKHtV2cmnQLw=JUZQf9FVt2d3sBQp79J3kcxBja3RP2Ow@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgBn1SmmEiJrAzhrAQ--.253S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUU5R7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj
	6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r
	xl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv
	0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z2
	80aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVAF
	wVW8XwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14
	v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkG
	c2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4U
	MIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07joeHgUUU
	UU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREDB2shzaUf6wALsJ

Hi Luiz,

All three are addressed in v5:
- example: qca/ prefix dropped (the driver prepends it).
- firmware-name: minItems 2 for the WCN7861 pair, else the driver falls
  back to the WCN7850 rampatch.
- fallback: in software this is the WCN7850 (same vregs, same UART and
  patch path); only image names differ, and they come from
  firmware-name -- which is what Krzysztof asked for on v2 ("why it
  cannot use same fallback since driver code is THE SAME").

Drafted with an LLM assistant; I verified every claim, decisions mine.

