Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675056;
	b=B51G9ItqQiu/G7fhhOmfz/xdIl2yUm6sX5uit/C4qVCJYKV/eAH+X6FYWPOjpWKwyXch
	 FWnry41TNFOWlsqHzWf9CF7eQVECh865qjhUnEbSYGnMpCOSzYjW6vrwvS7NQh5WRraBp
	 pH0WUOduu9MPEsTcb3EUJKLXMqiGnZ2uv+NegnvTc8nriwi3e4AzRV9LZfPOOO/Rsr7Ia
	 rX8C9mZk0UPY3SNWsibXIgtb6nRfZRHC4DFKFj+i4TQ1bFYrBYdNAuKRTDW0pwvCrPpOq
	 3V43mUw2o9aNjic83rkqsxA8NTWO3xJOTg6IrSKk7VbPVI/MGS4tTz02mV9rPaHGbGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
	b=m/eN/dt7CnuvyiA08MP54/ONrj26rnCIYA5aC01wkTFmKtryAR7sbN0e79Sz6s9mAKhQ
	 tLgkYs7xwjw7TAHf0CJKFQzl8Jqj5hS0z+Hr4OQ8u8QF2vD/EQeJH0WMdDOPKkParWQbv
	 GtVpBUObrT5T9/GJ1qQbcK/G/IJBENCgF/48G0LCisbNrIKoarFqt7vbtHoDJjKk+BqUv
	 aD+8WKmhtLVHSWwEmTqpHjFIh1Aho3yZ6E0L1I+V48eDluy9B/dvl4oenGHyNB7YCwq2P
	 PViBOOzCXqEsVQUIc4Njh5FpqtK88Ws9nn6sCFZB20PK41gaUVolLbeqtVJgCciQwbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDVjQs6f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF3F606A336
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 20:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDVjQs6f
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b0dba37a7fso27884397b3.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 12:24:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675055; cv=none;
        d=google.com; s=arc-20260327;
        b=RkYFfTndOqOMB8yIQzTbHNxaCE4GCINk31KynFAaWYvDMbJ1adNXo3dOHRPR9hqX2H
         WrqueVaqoGO1M7DMh/M3a5lrwPMvomCpWphy6VkLs3oC4vnk6n01iPxKz9UEMCFAahrb
         tw+WLhq6yBGZhpAB+pFyax4ZE09q+kzrxYnL7VwJioRlbXaYCIu6ZO+RpZPD20EJtteh
         BWUEsHlea7wZ9LOQ5ETXzCKBXjZ0Ti67Q+l+Z1DTs/84PSgv7wD2Rs2z3V2lftyaoF9u
         ZXa5iu+P+wNRRalS0hz0v9UoHz1lvUSxFN6cbK3JQmCW7/VGoURNS1wYV3pgIYtp13PX
         VLjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        fh=BpN1nl5ZDHIm8TSp4kGn1llXd3cNDlWVfS1F3DqzSws=;
        b=LO81XWxUhjMcxPihOkqjCYW3PZ2ggCSjD92OUero8px7NP4NywoFr4lO/KKuITkNO4
         2raBGMp46ZQoDshAHGBP+jN2LSG7xt+Rb42U5ZZrVH1cQnGRiGYNmBaLRqpFBf4pJpP6
         Ek7M/305PA/LuUXOGL8UcgW8GNS6NcfcBm/Cx0XFcK6aSPfA/BmWet/x7le9HqKEeBTK
         SA+7uwnDUY3acqliRvDnLs6aj3NUVxoHPogIXE7xVRr4AQS9b5v4mHd+ouxT2LPcOyJ9
         kGF2LYmJv/8UfVxsl1fv3SSXrZeXbHLNEFUJxRy6NlyAs1+R5v8ZQGUgqhbmfApyD17/
         7KWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675055; x=1797279855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=SDVjQs6feyMNcwegFYHADSFU11RIeEnV9Ct4XsXjErtBTROrkhomdbDyfudTogCRlq
         8zf5qYXzLaGPx5rVrZ73jc8dHaMchY4en5NkJFir1cuyWOxFhT1B2t6blaq8QgozBRw3
         4DfD5NaTbvR1aKO8PSWECUcmoUYVhGFd+XpjtKb8YF1aP9bvDEpiTZ03KTTlwPYdP02Q
         YIurm2TB7Vz11KyqPoNirrPT/6LojdYPqU2vt0131qgfdoeG+IQQpCRysLyZVAcBxedY
         nW1ATuMFXVlaMOz0n8e3zL2mbzScd8PFLYapceUjkJkMQL3Vb/cqr8NQF06sp3Bk9wvi
         lbuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675055; x=1797279855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=CfIO59d01MOaiiplUWxRu4q/CH9B7Eij6N1hyC9L5qmA38OTsp8PujtSuVZqpHMWVp
         t/evovKBuye6ge6v2gixY56kVPJt+uJlunGFoaNCeFQW7TQWvXrh/ReYCSqYequFRa58
         IvO+k7I2qRHohtzwnS3kn3HKyvoFo/quyiFT53yplziV8GHHTvE2YTdXOtrYKNtbuzix
         hJkQmpxDanw1ElLVxEBlwWCKpVHaLo0XTJTziNuT0s66QXgEVbHVgyqjMmDYWefp1yS/
         nhbYhOPBR8UFJBvy7yRhLF3NKt6JARjjm2GBd01HzgDvRzHb6h/uN47dAgmbYzYKR6uE
         Wl4A==
X-Forwarded-Encrypted: i=1; AL+hErHn+YUD+xLRHMasib4GcFO9Fv7NHn5qOkOyWBMQQiS6IKEn/HQV7knt1NoJyBHPDqhzGZ9VY7BxD8kXg72EZuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8smevTx2PWnVuv3oSKIEuKFkNCkAbo5AStbad1R8404WBUSKt
	Uejf9tQP1wbDaxk+TAMXY5EHEhr+nSqC35DFzVoDDeepWbJgoMCQJeqv+zgGGtt3ydJEYG2btKo
	I1rCz5QB7Tg2JXrMsO/aPVXa/mbx/DxQ=
X-Gm-Gg: AZFdTZdeLA0lTeIY9Bzo8NnHo+add8kjKKTAnOwT25uV37VYgQN749FuJC2vGJqj7Y9
	L7gYZE+ZAZ+9jKNz2tixW9UhuhALjV8Otqgu8iEJQCEY8yK+yl2yJWwOJtqlnRVI+KiOWFSPojl
	4V9Z/hNHtrIv2l7eKnq3iX9z6JmqEidmnG8VF7AK4H5IO2xlu9avTzopMWJz6zUFC5BvAIJ49Ct
	Qbu0Ab50R9vZgb9a3GMRt9K3r0YOVLAQoDgO4L9xPUdJkXCYTSTSKzEfDOps2YSN/Dhi/wQa2MJ
	mfiX2q7ArTNoE340214IezcyZyL3TNKeCjTTMwi9IByF7+Sg/WhAgvW22PlhchLsw8PshZsUrp1
	mjOFvAajqir0do1CSBNAi92umr/in2rR2o+Si33jgKMx8br/xZnW+sJ5G9XASC1bKtjMZKjp0pW
	ASThFcmCsk4keoaVGjcTIZVbhZL85kO/QvF+8W0SA6Y+UOYJcag7zNRDjNMl6m7nA/gig8reEMv
	sc/Yw==
X-Received: by 2002:a05:690c:d17:b0:8b5:ede3:ef27 with SMTP id
 00721157ae682-8b660dd8f27mr43063607b3.62.1796675055270; Mon, 07 Dec 2026
 12:24:15 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org>
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:03 -0500
X-Gm-Features: Aa3M54qkipqkbWHTd-ps54JdUG6Wnuy5siaonkeP3lECBg8DhbhykoTcXC9YnhI
Message-ID: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
To: Lee Jones <lee@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Alexander Aring <alex.aring@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, 
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, Chris Lu <chris.lu@mediatek.com>, 
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, Ho-Jeong An <tedd.an@intel.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, Jukka Rissanen <jukka.rissanen@linux.intel.com>, 
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Ohad Ben-Cohen <ohad@bencohen.org>, Sean Wang <sean.wang@mediatek.com>, 
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee.

On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This series addresses ten critical and high issues across Bluetooth
> 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> reference and device teardown serialisation, Intel PCIe ring index and
> NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> lookup safety, and Qualcomm memdump work cancellation.
>
> Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> Cc: Alexander Aring <alex.aring@gmail.com>
> Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> Cc: Chris Lu <chris.lu@mediatek.com>
> Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Cc: Ho-Jeong An <tedd.an@intel.com>
> Cc: Johan Hedberg <johan.hedberg@intel.com>
> Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> Cc: Kiran K <kiran.k@intel.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-bluetooth@vger.kernel.org
> Cc: linux-mediatek@lists.infradead.org
> Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> Cc: Marcel Holtmann <marcel@holtmann.org>
> Cc: Matthias Brugger <matthias.bgg@gmail.com>
> Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> Cc: Sean Wang <sean.wang@mediatek.com>
> Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
>
> Lee Jones (10):
>   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
>   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
>   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
>   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
>   Bluetooth: 6lowpan: Unlink devices without allocation in
>     disconnect_devices()
>   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
>   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
>   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
>   Bluetooth: hci_bcm: Avoid dereferencing freed device in
>     bcm_device_exists()
>   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
>
>  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
>  drivers/bluetooth/btmtkuart.c    |   3 +-
>  drivers/bluetooth/hci_bcm.c      |  22 +++--
>  drivers/bluetooth/hci_qca.c      |   2 +
>  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
>  5 files changed, 120 insertions(+), 86 deletions(-)
>
> --
> 2.56.1.915.g69d5ec7298-goog

Sashiko flagged 2 problem with this set:


--=20
Luiz Augusto von Dentz
