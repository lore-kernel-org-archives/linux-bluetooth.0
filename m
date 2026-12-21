Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870110;
	b=B1TnwMqqIa/XRkayATLHXvWejo0MelF16raR7bXwexoJkYXIAv/WXPT7EG9/FsZnvWk3
	 I1zfQ/23eyKRm3vVQonphv4uQMbN2ZNQNen0KOtkZWsaoPdxgZT2R2nY4TSgtIbtVorY6
	 G4hnz/3qbzfBtk7+M0oR6n9gCfrvLfg7Sl/+Hf3EicynP22MoSPpfkx7jhwlox28dc+Sh
	 H1TvIQ1v+/CsjsZl4WutfZNTboMRcgx96nPGZZ7UbE6TUUyyelVcSBBJaLNoJMvYL/OCg
	 hsw0vZnIYWy9y4U120cU9NI/l0Zu+RQsdmMjAYjOiYByL2IiArlsMmJjfMTHB352qRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870110;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Type:
	 Content-Transfer-Encoding;
	bh=DTPJnpuBLBnLl0aJGTX6a3uP3cjCgyl/h9WZGTaBMwQ=;
	b=c0RQGGhMYI/X0y1ZY3tCPZYtKI6S9ltbjTabq6jjLhd1LxtoIGhBs7OKrsv44cmxMkLV
	 gVF9SC1PKRvT0PtwDDAY+Bkerf/fnmHD28Qm3Rr5dThUBOrl4pvY/rp9ghNeXCqghfvyC
	 nPje/Nop+TCpWC6Fz97PU5l9VgNrBIp+msgq4ZG9Cu2FQ1UZpAo44vG3i/hG4owgoP1/J
	 E484vGbRG9IjmDkmDAD4LJ91tV+QBHw+YdHvFSpJcjjxXTwW9awc22LcjwaWJAObs2KP4
	 4zFQz/YvUlSk61RslQa3sizprcSg2A86eJ5DvQtXUR8nVORH8VbqsVIEjw8gx3JT9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Yzyt2p1R;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B231606A333
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B231606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Yzyt2p1R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797870107;
	bh=RnDaVldj4d9Nf5RYTBBiFQhc2uh1ROfd60LnLwxuHkM=;
	h=From:To:Subject:Date:From;
	b=Yzyt2p1RcMwUYAuBQiHAZguYju8yX9YBa6+EKsN1SoY3WLEcCArY+O7+IhkT0fN8t
	 4JG94A41/R1XE0wRFZxZ8fMYAunHUD76bF8/0RfuDJ5AKw9nb0eRtSv30Ot3Dw0WMQ
	 T+OqMEauS+Pgj2C9UNPtFfWzCLpiuJxLlazvUJUTKyi5tTapbt4Lc/IFcSGixiuNq2
	 zWR6oWkVHscn2e8YJFH3SMtUbETGcyImreuh1uvMTAaBHIgItTSS+8wTCN/ntKOO/x
	 6Bm4Fu0FL564Dfw3O8IkhSsD3q6e5vOP9fX192HaBGgFwu3tXMCitVHOQ45YNEgFs+
	 Am8cgpSXFpl6A==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A107317E00F5
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:21:47 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v9 0/5] client/btpclient: Security Level reporting
Date: Mon, 21 Dec 2026 17:21:36 +0100
Message-ID: <20261221162142.1373440-1-frederic.danis@collabora.com>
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

v7->v8: Patch 3 (BTP_EV_GAP_SEC_LEVEL_CHANGED support): report
  BTP_GAP_SEC_LEVEL_NO_SECURITY for BT_SECURITY_MEDIUM when
  EncryptionType is still 0, instead of skipping the event, so an
  unencrypted connection isn't left unreported while encryption is
  only desired but not yet active.

v8->v9: Patch 3 (BTP_EV_GAP_SEC_LEVEL_CHANGED support): gate the
  SecurityLevel/EncryptionType postponement on a new per-device
  conn_ev_sent flag, set once BTP_EV_GAP_DEVICE_CONNECTED has actually
  been sent, instead of the live ServicesResolved property: on a
  dual-mode device, disconnecting one bearer clears ServicesResolved
  while the other bearer stays connected and already resolved, which
  was dropping security level updates for the rest of the session.
  Patch 5 (Suppress duplicate events): reset conn_ev_sent together
  with the cached sec_level, on disconnect and on each GAP
  (re-)registration.

Frédéric Danis (5):
  device: Provide Security Level props when kernel supports them
  org.bluez.Device: Make Security Level props optional
  client/btpclient: Add BTP_EV_GAP_SEC_LEVEL_CHANGED support
  device: Reset Security Level and Encryption Type on disconnect
  client/btpclient: Suppress duplicate BTP security-level events

 client/btpclient/btpclient.h |  2 +
 client/btpclient/gap.c       | 97 +++++++++++++++++++++++++++++++++++-
 doc/org.bluez.Device.rst     |  8 +--
 src/adapter.c                |  4 ++
 src/adapter.h                |  1 +
 src/device.c                 | 31 +++++++++++-
 src/shared/btp.h             | 12 +++++
 7 files changed, 148 insertions(+), 7 deletions(-)

-- 
2.43.0

