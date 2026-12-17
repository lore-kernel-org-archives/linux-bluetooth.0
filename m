Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545827;
	b=uW0yrL3vJYmGOzY/sYzpR7YTWsQSFLRkIh59q+0AiylMAi10ojH7hWs+OaaGGEIiqhxm
	 TYFe3kDDauu0REx3TI8Hf4Prfav/N+l6afur1P5Vgmu2z3JuI2Fptlr7M9BaiiYtIU50s
	 sYU6gigqm/IeUXTZ9jS6bx2SyNSCL4GNyDO5HDDim4ZX+cnArYWrO8k+HuD2eDjhJ2/6r
	 /yb1qFGK0ZD6i8cgEEQkMfsCVhEXYrvziYx5IXkIQEi37UcPHL0Jsr0AWud4IC8cmb2lU
	 3Kjdni08otwSoSjQGXoyt69TOHrMme+EheNNK1yHxC9hSauJ8Pa+wgGZe3+eOw52nog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1cFHqZLwMSUVhtjPe1YsoLRtWU/Zp8RFHgjphB2PDQA=;
	b=m6y4iCl5JuoaY0B1NvrXTjb5sM8iZT9LlpVkt7ItqMxHhRRlX0anRxjbGVOCvSEB9+m5
	 d955oALGSTjG6EqUzefPjkcDzQ4KLRT5o7ttAY4Sq1Rh8KWU0k2mO5y4DH+gs2esy2tUf
	 Lhgrqseah1jr6i8XQIuHCvxu57D+h2U4L7j2jwcrNkkqYUdtgWbiwphnvU4wuldYzEbYc
	 FvXx2DId9MLoL4AqtJ+j2mg9dNxJ7G5RffgypL2pmjJKQXkyEKz0kwRY2GCRetYJEyopj
	 x1D5PtxhT/T50+V5XBggNZtILvDKn1Aug7gnm3XYB+GdzTJWqpqxnJ1BLJanRqdPpZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbY6yMRH;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A75F606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 22:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A75F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbY6yMRH
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9a19f3f34e9so199523241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545826; x=1798150626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1cFHqZLwMSUVhtjPe1YsoLRtWU/Zp8RFHgjphB2PDQA=;
        b=sbY6yMRHSGhl1Oqz6bkRLGx2KCLlkj5b8XU1g2oUW3+VF03H5wDHZi1/QnInoPqUtE
         249ph1N58V6jk6kf1FCy/w0zGUIVzPr6x6serFW+IRelu5lRiTV3wK+nB9bW6tNwsdfh
         yt4uRU6LL6M5q76V0H2KX72nBpRsUGmReRvMz+C0rb0En4CkU9ZPYaXIWOav9WY7llrR
         qhxILFpBk5Z8o5Ymk2qW5Qqr0OsixI5GVUvTaeDiusCcG2PzwmRaBSkXq829u/sVtCWt
         nNNtD0tSLjbnkLj/UBBFXwJ0kacJ/YPfkcLRu7K7IjfhrrypKXWsIMVbIaKMJjixRoiN
         bY/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545826; x=1798150626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1cFHqZLwMSUVhtjPe1YsoLRtWU/Zp8RFHgjphB2PDQA=;
        b=opmoMDO+6F+gxbHkpn+uDaK1CD+oOlezTctTzn4AdrbDe9y7yGLC7ouqHTD08ZRjr2
         C6gcC4TO4IabEOUYY2/5Qey02FGqsUegIA/pUdx2zkIY7P85GEtwNJMIHilLJbY672P8
         yErXHolY7wadNCW7t5IXVrDval90BXIp54CZOrVkpbDrcaO0F2jxHQlhZmrtCCR8KSbL
         M9X18tI3FR+9yvCjVuCLYFthoJzGFraJyuQRrtwTljVVXxY35miMZhZkuq0G00+T7EIC
         Mg0Om3YtIMa2IoubyNK6TY3yNbEgxPfwjfTvm0z8+QFgEdxOQDawk6BMnQFY//gmhXca
         U3sQ==
X-Gm-Message-State: AB4q+uEsjlQZCavwGs89tyO2oQ+AjLA6HYp4zBSu11iVG0dGx3T2riNp
	mQB/2ElP29Wncteq+U0qgWZ4VnXw+J1IpQXEUBTI4YRfuKwdj85qgZHMVxwTILKf
X-Gm-Gg: AZFdTZdXZbcCkWMjMtx7G3xlvO2qU955DHzEs3fhZosl57VYncS7A57kRNt3RyAxe5W
	Qu5dUipWsPxTzvnziLtnFwWqDFgWyVlOXmm1PNGZzEWsvOVRwxIr/1C9sFe5veOhNqQgywYDg/r
	kAv2JRRAIkqvgwiyVqu46CgX8dN1K/UEfkJ2M4vJ3VtfnGwu6gjKZutsSLSbR9//C0h6BIGCSMJ
	aUKUkHs/S7QqIRaAWshzAPOCZdFhoUpLAczlFFOI7ctndc3yl+0h1QK7nsJ4eRzf1RMkbEwWhDp
	ql9QO7zHAr1zajofB96foTCgBAN41ZkR0OHX93Y3dtB6hXBEOEAgBWD77pC56uimD90bB1v3RK4
	URcFUUV+rjzMmOZwnBuc9sotdogaZRI2+aH3VW17U5ZFAAMiXJf4EmQtWC3lLW9Uv/xx7B+cUJb
	xZXBLbupp4NN/rp/7Vuh8yFCeIPQDQrRQ05cVHu2cbj7l0VujsEIYylatvswIaDJH7qCGZ3RHba
	NfiAqqRXFdW3cWCbco+Fnf7vPPNd69SUFLuiFoZh7QNDR/Gb2uMngGpFQYAs2Ho1d85YHctfMXH
	MA4r5g+ZKzv6gWyNuWGkV69VHIpZpb7jv57q/oxZphHNosmnhL79ISpuk326KksrZHRxpdIaegS
	eYZQ8sa+4W1Q7M8GkipQama1NCQP4kM2mo6AUOxmTaiPLwA6UXrha1SDv1w5xkDhOnFBAwjFfEu
	se
X-Received: by 2002:a05:6102:a4d:b0:7db:19e5:c9fb with SMTP id ada2fe7eead31-7dd6c1f8abdmr2084258137.17.1797545825832;
        Thu, 17 Dec 2026 14:17:05 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc075fd2bsm3202108137.3.2026.12.17.14.17.04
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:17:05 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v6 0/2] Bluetooth: btintel_pcie: Add Bluetooth-initiated TOP silent reset
Date: Thu, 17 Dec 2026 17:16:57 -0500
Message-ID: <20261217221659.1192561-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

On supported Intel PCIe controllers, recover Bluetooth from hardware
error 0x13 without unbinding WiFi for a product level reset (PLDR).
The common Intel firmware hooks are already in bluetooth-next.

Patch 1 uses the existing reset worker and passes a one-shot request
through a function level reset (FLR). Setup stops at the bootloader,
requests TOP with the cached boot address and waits for a GP1 reply
and boot stage zero. Success queues a final FLR. Failure falls back
to PLDR. These steps use one Bluetooth recovery attempt.

Patch 2 enables this path from SCP2 onwards, excluding BZRIW, on PeP
controllers identified by PCI subsystem ID 0x0012. Intel reviewers:
please confirm this selection against the companion RF identifier.

Changes in v6:
- Limit the series to Bluetooth-initiated TOP. WiFi must not receive
  a second TOP request during this sequence. A role switch continues
  the same handshake. Unsolicited WiFi requests are separate work.
- Drain command work and suppress further HCI initialization on the
  temporary binding. Serialize exception notification with setup.
- Defer TOP initiation during system sleep. Keep the KUnit fixture
  separate from these two driver patches.

Both patches built with W=1. With the separate local validation patch,
28 cases passed on x86_64 QEMU with lockdep and MSFT extensions. Before
the fixes, cancel_init observed stale HCI settings and cmd_drain saw
the scratch bit cleared before the simulated command finished.

The fixture uses synthetic HCI and PCI devices and task-local KUnit
stubs for registers, firmware and hardware resets. It observes dispatch
on a test queue and runs the worker in the test task. To reproduce with
the validation patch applied:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
    --kunitconfig=drivers/bluetooth/tests --kconfig_add CONFIG_BT_MSFTEXT=y \
    --kconfig_add CONFIG_DEBUG_KERNEL=y --kconfig_add CONFIG_PROVE_LOCKING=y

Cases:

  btintel_test_variant
  btintel_test_suspend
  btintel_test_suspend_handoff
  btintel_test_cancel_init
  btintel_test_cmd_drain
  btintel_test_handoff
  btintel_test_cancelled_download
  btintel_test_split_reply
  btintel_test_role_switch
  btintel_test_terminal_nack
  btintel_test_handshake
    (ack, nack, unknown, no_reply, stage_timeout,
     command_failure, remove, wifi)
  btintel_test_image_guard
  btintel_test_boot_address
  btintel_test_version_tlv
  btintel_test_boot_mapping
  btintel_test_gp0
  btintel_test_rom_ring
  btintel_test_exception_wait
  btintel_test_fallback
  btintel_test_late_rx
  btintel_test_prepare_exception

Physical reprobe, WiFi coexistence, DMA, interrupt timing and power
transitions still need hardware testing. Future driver tests can extend
the fixture to transport rings, firmware parsing and coredumps.

This builds on Chandrashekar Devegowda's earlier work [1]. OpenCode
assisted with implementation and testing.

[1] https://lore.kernel.org/linux-bluetooth/20261216155858.102529-1-luiz.dentz@gmail.com/

v5: https://lore.kernel.org/linux-bluetooth/20261217204451.1120604-1-luiz.dentz@gmail.com/
v4: https://lore.kernel.org/linux-bluetooth/20261217173421.918633-1-luiz.dentz@gmail.com/
v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

Luiz Augusto von Dentz (2):
  Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
  Bluetooth: btintel_pcie: Enable Bluetooth-initiated TOP silent reset

 drivers/bluetooth/btintel_pcie.c | 340 +++++++++++++++++++++++++++++--
 drivers/bluetooth/btintel_pcie.h |  26 +++
 2 files changed, 347 insertions(+), 19 deletions(-)


base-commit: eaf13bbb92d946ef0958202fdddc44febbfafd17
-- 
2.56.1

