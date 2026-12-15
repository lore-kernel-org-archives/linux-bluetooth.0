Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319744;
	b=nwW6Vd9AOXNjCSnKYRCRKYeuPOihwyWbtLPBkcFgf1wryb6yOYobv4l0xJ0Wc/emdvLk
	 IHzJi9p8X9VQsiivyFFrl7isShjLjqOqwJZPsbeXJsicvI75zUerOjrkRQdIzvF6j1XBF
	 wtYic2vPnhV0qVeLWBKTYk1RQ6nJ+gn0yYArFylkaqu8gLcZaWV+iSceIUvYUXGizd2p1
	 K6V5fGiMz2AkPIp2+qyn2NTehXtNrP4yN7WSGnu4UqXdc/rBbf7FCSKkBfRMAm9i7B/Wf
	 SM/k978nvlbrh8PMz/6CBNPkKzDIGfEHaN7xwxDVdwQ2cGLdfvJFBr6+tei161zDLaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319744;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Type:
	 Content-Transfer-Encoding;
	bh=3PzkfIcj6o0IpUFO/66URhMXybmW17p5N9+Zt1EjYRc=;
	b=M1up9VBG/x+4QnUKLDkclbIfeFsb11JiSUMc9WE7AAJGi+fzri29aYe/E21/fs5q1FBF
	 ifpkpM/AKHVZsM2hQxwT+vi888POX3dCi3FTT+zPsW4I58SlsbdVQoHK/pppwy4+9gtz0
	 n98zvx6B74drZCljIS2qn3NHXvDbcuuRkQEsR4uKiIdKHxA0NsNFcJ/1tw6vJYvOVmCj0
	 dgvWMHD3W7zxEK0qRKsmbQ1mNXIy2xiqnjmIwPZEjETKnwyj2OwFwjK9jZQR/pysED4Kb
	 Jmt7BlihzxmDo8W6XbjRFo8raVM750SsihXTfY8fY+cYCwi7kQwY2acgaKxub9S8sew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Hq82yjvh;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507AB606A324
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 07:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507AB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Hq82yjvh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797319741;
	bh=PZGGsyae+GshWdjcMifby+NhLumW10kJLE9DVIkyiUA=;
	h=From:To:Subject:Date:From;
	b=Hq82yjvh/S+3oftw0ciEWs5Pf/jPuHS6hpGZDgzwPPDNDJQUXmQRTS9ahTB1E826D
	 XUaMOk1Pcm2sSVjU/mUJFiaqtzvJk4eh0VbczqN4caZ3KIX1ZGUReko6w5sQWdg6Bw
	 /TAwzG76K09TaF9fA9rByC5J+EskCfax79SNSp/l75SwwHroPnGMvZNlbk+CjeRwqP
	 drja9JlkhNJm7E0MpSSxx7WOffsBm7LOBKX4xEj/hDAttqw5Ktnen6WFGt/3AQHYbm
	 3Lq2gv+jGwTIXunxWwqQ64oTI32+8lW17U9PdI66nEFNEb/nzIkl5TjbK2dbAva24i
	 WPzWlMOQwfkHA==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 00E8217E00B2
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:29:00 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v8 0/5] client/btpclient: Security Level reporting
Date: Tue, 15 Dec 2026 08:28:44 +0100
Message-ID: <20261215072849.2932468-1-frederic.danis@collabora.com>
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

Frédéric Danis (5):
  device: Provide Security Level props when kernel supports them
  org.bluez.Device: Make Security Level props optional
  client/btpclient: Add BTP_EV_GAP_SEC_LEVEL_CHANGED support
  device: Reset Security Level and Encryption Type on disconnect
  client/btpclient: Suppress duplicate BTP security-level events

 client/btpclient/btpclient.h |  1 +
 client/btpclient/gap.c       | 90 +++++++++++++++++++++++++++++++++++-
 doc/org.bluez.Device.rst     |  8 ++--
 src/adapter.c                |  4 ++
 src/adapter.h                |  1 +
 src/device.c                 | 31 ++++++++++++-
 src/shared/btp.h             | 12 +++++
 7 files changed, 140 insertions(+), 7 deletions(-)

-- 
2.43.0

