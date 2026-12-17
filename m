Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524340;
	b=k1vYqvLZWeqc5b+3sSa3TbmgZsczreRS4rUUzeY7yvBSJkos3lJjet9gj8u3ZVwWy5RA
	 bPVo5l92JrBSZM36g/bRinSsQvRfsNzq6WqDkYBt5hT6J+wU0a3IYxfZ610a+xU50Ieyr
	 LzwvyWT55EKGITJxJh0OK48cgn6jBrdlVJ4+Mgl4mSEcguNOSvyhpU+SglRpMwuOBab8x
	 31zlmoe7/NIpZEADkZ7h5enDaMh4DG2TutYdQWIJ4NuDAjDHpbIHeLbH/2oleAWC/vwYo
	 Uq2W7bSrsxF/K8cc2eUKesFxUmqKNViLduRzCK0YcJPblAFF+HSHe6ibgKW0mBE7Tzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OcFuB3dU5hNwwwaSt4gQKg53KgljEOUuKj7s7LiTqGE=;
	b=Q1N0CHg9IH9mhlu+GRJWO5gLFdw/RDcijNf21e7BdSDlAta819riAPzWYvogV0eyok4R
	 Z3MGB6YvP8k9WrWTU05Gu15UXr0uYN2xh3oo1J1VGjysmy5kDWc7A/tfKns3geb/9HOPE
	 /Fyfod6OS3MU66xzewAJ2s7qq49TnUffMuiM1tYLWJjNCGunQiy+jadR0NHpDEdlcWEM8
	 rRrVkCDHLlyKQxCFEiVrLnrwBAN4Z91aT0Bz/rMK5xbPMlgzM9wTWi5eqp8yVNiemNvZ7
	 mjQHlyBSQbKyDNptn2Z5rLmsFXaVgvZdEPpvd8Fy0dl84KEUeSaQuGgLJhX6FfxtJvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p4iW8/gE";
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1604C606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1604C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4iW8/gE
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so282156137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524339; x=1798129139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OcFuB3dU5hNwwwaSt4gQKg53KgljEOUuKj7s7LiTqGE=;
        b=p4iW8/gEDh99OL1603d4I1xxGifIkO0NZukFeRUYPo1JmGcjnxOvuaJzOPsyOn6OhA
         v+TUMXDGi1D8LmY2aKJPag09WQZ2y0URAbRXXgPYzLBauq9YE0y0qRVnShhOdl6HcPBR
         RbCd1fzBVLPfLLCGpgKshOwMUF/5Y288ZrDGJq/Lp7PXFEVKX7JsggxMCLcia3Bhtmhq
         kbIY/DYPYsK10JPkIxcnOCQEKVfxcqs19u7gcBMEH8WCFeQ9GKfnS5eOVbMEoask9MVP
         VG4tHpQ95iBiXRIhpfKEzPIoM0J9MsQTD5SHKC3x578WRTf6txPjMF4S9Z3x4gCcAjt6
         +qtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524339; x=1798129139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OcFuB3dU5hNwwwaSt4gQKg53KgljEOUuKj7s7LiTqGE=;
        b=i+hqo4nsRnv6NgELAT8bzo1X6vZRZR9jIKZKplg3TnmEA2SbUOtud4/KGdscvyAKa0
         FGfTNZJFLxGaB4g1FNLqMhsVq+KjhzNvN2pPaGxEIvVleYPXKxFNQPa931GKLJaUi1o0
         VwgnkJV7OFisifMp2vrfSzdf8tZLAKnzSLYBLdofax1aCpiQstfqpLpzjVQOujGEvm/k
         ThhqsSSgvOKRbM2tGn9h7/FK78+0Au7iSbPtxa2OghrPy3DLaaEi65LRjIR+NTFHob38
         VqV4Wrkitb1ZwYHW12QQUsMZaMnrUp3lp8gL/ersff4vfIF2od7PhzRJ8wOnuKUX+cGT
         1b+Q==
X-Gm-Message-State: AB4q+uEqgTyJPX6uVGLBqQVt/pk3FiyiKoEcSgW4zBE/HLunNrK+rey+
	hQ/qCBLLfj14N1WP7MHEp/17MJ23pqTskgUHxSGxGw+eQLdpYfgsSj+jvHte5bzfpHU=
X-Gm-Gg: AZFdTZcqZA3bKhskARl84rsrXSXen/HGzCbTzl9ORy6MhS70Y7AHmXseSl8lROyUtYh
	7eWVH0DTzs6XW5yZ8dFSSnOl9gfCmQ4AD+qxLT+EYHk7CrZzPjEQLZtJ05YRWhCTfGRFvgwiSkF
	YNw4+2O6A2F02T/xdV5t47HLcYqVK6HzFgS/Fdy5+Uw1xLvHMH+Ldy2HY1gu1Xv2Y5Sy97IkeSD
	kCF+nLZyvfXAGPfYdC1jzQQedB0taSy78CWmU69+qHXOgbk6XlJQynSRSoZHjMh4a+OrjJSab4f
	mo6YrYZ3Q7xNhCD0PD7p0Eq3gVTzys/86rR2O3vfWnhb0DR8HiZzzU7jzWkvJKSH2JfIu3atvkV
	4MkrKg7GJbzqun2OmMMJe0isSQhmqZ2MmioQgHEPNh3bfcYf/iZrVrx8FSG2zuD/g1OJEi6DyE2
	E2NPnurMeZ0bduEZPgyl5S2ohR0Gih6vno3L4BgiOaiUq0lpWXHeWp6vWg1WA6a7znKS2YGsUHL
	PQ82mZbHaVTaIG2p0Rrcg0cjKnkAfM3oUpb2SJJU5+cQw4zJ49FAHUuOPYsPuwZ0pLMpEOMCBwl
	43HQ/3Srb9304gp6aYxCDoTUZOqD1mug6QE+tb7Fi/WUKtzL+YeEkF2fBbUq3Zn6HDHC2qyKc7i
	zBly34eDFtwcbYWqgegcSxIlDnkTg9MaTZSLUz6J1hy6IFLZjx67LKJ+2l/RUzuWDlaGO0FjHz1
	ID
X-Received: by 2002:a05:6102:8491:10b0:7dd:76cd:444a with SMTP id ada2fe7eead31-7dd76cd4e32mr561969137.22.1797524338879;
        Thu, 17 Dec 2026 08:18:58 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm2829083137.7.2026.12.17.08.18.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:18:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 0/4] Discoverability across suspend and resume
Date: Thu, 17 Dec 2026 11:18:45 -0500
Message-ID: <20261217161849.754040-1-luiz.dentz@gmail.com>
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

Document how suspend affects Set Discoverable and check both timed and
unlimited discoverability with mgmt-tester. Timed discoverability ends
before Controller Suspend, even if the timer would expire much later.

Also check that a failed mode change preserves the previous timeout and
that advertising switches back to a private address when discoverability
expires, including when active discovery has paused advertising.

The companion kernel patch is "[PATCH v4 1/1] Bluetooth: MGMT: Expire
timed discoverability on suspend". To run the tests under QEMU:

  tools/test-runner -k /path/to/bzImage -- tools/mgmt-tester -s discover

All 29 tests passed with kernel v4. With v3, both scan failure tests
timed out and three address tests failed: legacy advertising, extended
advertising and resume with two sets. The shared-handle case passed
with both kernels.

---
Changes since v1:
 - Add two tests that reject Write Scan Enable in the emulator and
   check retry and expiry through MGMT and HCI.
 - Add four limited privacy tests covering a static identity address,
   extended advertising and discovery with one or two advertising sets.
 - Update the kernel dependency and include the test command.

Luiz Augusto von Dentz (4):
  doc/mgmt-protocol: Define discoverable timeout handling on suspend
  mgmt-tester: Check discoverability across suspend and resume
  mgmt-tester: Check Set Discoverable after a scan failure
  mgmt-tester: Check RPA updates on discoverable timeout

 doc/mgmt-protocol.rst |  11 +
 tools/mgmt-tester.c   | 530 +++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 537 insertions(+), 4 deletions(-)


base-commit: c0a730900122b0aa87b01e748870280f8d8ea35e
-- 
2.56.1

