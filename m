Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895044;
	b=d4cTAg3em70NS03jp5s+XrugZk9ELSkGE1gB7Om7HHDKF16x928RyduZHMmJ7hLHbIk5
	 1HBp1fbsrbnurjur/VlvTDgeUuqGJfImIJ6VXZ26OKZeBxieptyYzceivRWatdHxB3ccL
	 x0g8Ar0EV/Rr+Q6spniXNl3AS7nBUsLzBfirKIDQt6jM5trQc3fKOrV3YNS8TuUuAXIGb
	 ZQXEZAcL4a0wvOAZZbLvdF5KEliTsYKisDto/sHs6kOa/ylZVBsW7LO7cv5fexwldodKA
	 GD7mCCK7AVhSLlAeqW+C6scp3pyCR3JOWHc/kpG1UL1gEjd3B4drrv8JHaJEkTvd+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895044;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Type:
	 Content-Transfer-Encoding;
	bh=0Fl0G3Gq2Bj8rm/4Pcl6Iuaocnk4EwGUTDO00fdtuOc=;
	b=X1+wNChS3JxGunmlF7yJrVAk2bd1GxkO1LQe9OmfGw729mrgA7qiDX26oxgJSEwEA/6H
	 UiW0XYv9WX6V7TMb/EIBU9c1A9T8Nn4P4WTm1u054E56ejgLqSRKxri7knChYosHNjGss
	 fT8ZZLuE4hphFQmP8qs/MpRgQE8Mi9H5dKGWtEU0N4k5wtPZyotQwxDAwoTGu2du/D0Qk
	 JkRBqR0WtrggLGeFX6Pu15oWw9rfzIlke9MdkPWmde/bnp+KCIdCBzv/11/G1lDjoMpB3
	 xVb8ql4LW4UupFbqAgLiQ/QURkjs7am+xd/dBNe5Wzj1HGpXjaJ5L1SSfDwNEZVRf2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ldgt+vu0;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F204E606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F204E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ldgt+vu0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796895042;
	bh=49+U2SVxbhjmp+koMTaQpSby+Y8nZVwJpCp93u/V7Nw=;
	h=From:To:Subject:Date:From;
	b=ldgt+vu0KLqNWJWhByUDkM2HsbSPFU3ozVYRmLpLEDtTXactdFMRSQ6WM0Pb0l2pp
	 oHO7q+cJw9CoIa2vSHzsLAJNAhfKkv9Ap7Ep6dJbpQKcvML0iiM8b/JN5G7wj+knUn
	 jkqkoPWZADwuHPs1Dvmq+toBXi/SpxC6v6dovrsRiAdROPtNvWMR8t4+/VpDQaYplM
	 o8Cic0EwD5Qs0hAxXagdxtl6oUgZaeXg99XUOVvoluC4mparJVkbf/bpj+GhIQzhwA
	 VQKHbwiogoMP0Y4F9Thi0EuEj67zlWGVwkeCsrmuU+JqBM2fCJugm3vGSE/TCD79mO
	 TQRVnbl5L6hAA==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3B15E17E0183
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:30:42 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v7 0/5] client/btpclient: Security Level reporting
Date: Thu, 10 Dec 2026 10:30:31 +0100
Message-ID: <20261210093036.2403214-1-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Set org.bluez.Device SecurityLevel and EncryptionType properties to
optional so application can access them only when they are meaningful.

Send BTP_EV_GAP_SEC_LEVEL_CHANGED event from SecurityLevel property
changes once the device's services are resolved, matching the BTP levels
expected by auto-pts.
This reduces connection time for the BAP tests.

v1->v2: Retitled patch 1 from "device: Provide Security Level related
  props when supported by kernel" (subject line was exceeding the
  mailing list's 80-character limit with the series prefix).

v2->v3: Patch 3 (BTP_EV_GAP_SEC_LEVEL_CHANGED support): only read and
  report SecurityLevel when ServicesResolved becomes true, so a stale
  cached level isn't reported as a security-level-changed event when an
  encrypted peer disconnects.

v3->v4: Patch 3 (BTP_EV_GAP_SEC_LEVEL_CHANGED support): fetch the
  device's Address/AddressType D-Bus properties instead of reading the
  btp_device struct fields directly, consistent with the other event
  builders in gap.c.

v4->v5: Patch 3 (BTP_EV_GAP_SEC_LEVEL_CHANGED support): also check
  EncryptionType before reporting BT_SECURITY_MEDIUM as encrypted, and
  refresh the event on EncryptionType changes too. Replay the cached
  security level when GAP registers, or a device proxy is added, for a
  device that is already connected and resolved.

v5->v6:
 - New patch 4: reset SecurityLevel and EncryptionType to 0, with
    a PropertiesChanged notification, once the last bearer disconnects,
    so a later unsecured reconnect doesn't report a stale value.
 - New patch 5: track the last BTP security level reported per device
    and skip resending an unchanged value.
    Reset the cached value on disconnect and on each GAP (re-)registration
    so a reconnect or a new registration still gets a fresh replay.

v6->v7: Patch 3 (BTP_EV_GAP_SEC_LEVEL_CHANGED support): Use Core
  Specification numbering for security levels.

Frédéric Danis (5):
  device: Provide Security Level props when kernel supports them
  org.bluez.Device: Make Security Level props optional
  client/btpclient: Add BTP_EV_GAP_SEC_LEVEL_CHANGED support
  device: Reset Security Level and Encryption Type on disconnect
  client/btpclient: Suppress duplicate BTP security-level events

 client/btpclient/btpclient.h |  1 +
 client/btpclient/gap.c       | 91 +++++++++++++++++++++++++++++++++++-
 doc/org.bluez.Device.rst     |  8 ++--
 src/adapter.c                |  4 ++
 src/adapter.h                |  1 +
 src/device.c                 | 31 +++++++++++-
 src/shared/btp.h             | 12 +++++
 7 files changed, 141 insertions(+), 7 deletions(-)

-- 
2.43.0

