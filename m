Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922669;
	b=A27OeLht8403S8MePmM5PyFZdd03vrc2YEbNJQcvmm5sD2cuGxjUUIbplVhGCzY76pOu
	 vvF2bOhOZnkCSjn/Aub06Jk0wmuyXAvnaHe1nOb5tNfY612bF834yZlUPgaRIYm/mu3uJ
	 UIev/50AIq4bjOlhCyE/95n21s9zKkQo34WhMgAEa0XcLLklshDCG4+545fOBvisyas5D
	 xM8zsLNaj1MFfnyB/e2e3Bi5vBjwulzbbR+r5XycTCRpa2pMEGS7r6OA0Z+HPAiCQHgjB
	 DPwRmXamtVnnZKnN6w4xlNKzQmNwCqNDrRzcxxaFNQVeHdsvWqIEfyheccBIDPPsE5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922669;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=06TGNpW4x3kn84YTO9TcwMRneI0Npyt5mW1BZkZL8OM=;
	b=LWg14QUtnuhJrV8lC2FrXPCQYmHIySuhoP3bs2NQGhoBlFu+etVZDyoMEKXfj2JKdCZf
	 6I2xcQZGdJNEfEE2HPIc4tZqJPXnBi/1hR9q5YNsWhsdhRsY9+x80XpWeytARcFcUVGcq
	 EyjX9LhgbOscWSREt9tIoozc42AuCI+aXtmv3sUwB7taju1ZBfRC52bOCkRGeiruqJfm2
	 YQr0uIMX1oir30R3ojnOdifYpNg7Lg8LfJa4EBSUkDNpHyAQr76wow80gwHzJjFmwLzSr
	 1gQ63NWQsEv++wawBc7Lf/tuTECJfL4sw1v3whp44T62exg21YJlz28uibaRSJyqNeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KefaRWCq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793F8606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KefaRWCq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796922669;
	b=y0GVIuuZBqDx1EgkiCARXX04CJ7B5PVrEDyNwkp0H9YJ31uJLF6/PUTclxifB6yLbrdP
	 XgR/EntS6pUsd9xeuQXcmG4asig6FP7YIgOmSoVlfSyZ2mrsf8/flUhFt+NA/Y1NEIyLy
	 XaWznsjxnGmDECYsKsG6WjPqc6LRp9ZOAeb27wWAwD3RbCLoaOChvtDcUZSVY11mexWxb
	 eKktnbIRwTT+f0PbXfaV9bRK7T7zBXGeoGYa0O5EbKuU7kL6iZi6QX0ZOvLcZtDFnuDUA
	 F/D+NMdrj2Kw1nsrPtLkpUG2P/xhi3M2/wiygH4mrG8uPX0o/TQK+cEYJbEHCycfSmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796922669;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=06TGNpW4x3kn84YTO9TcwMRneI0Npyt5mW1BZkZL8OM=;
	b=JCuvYt+tqWb3JurSK9BNwSl8pP1yt2uAYtPt0DiWjW4nG6ZhLfrrOYN5PFkuXrC+VbrU
	 9fUGYpxpTFXuy5IuZN9G0nCDVjzkm/xMRclX213zUKzWe0+S5fhERsowY7J6nndhvYWVl
	 p3QQcOXLu7TSdtxSAEdazOOABIrtpvRa8r1bL/gj3EdpbAEZKZumxWe0JoiqDLhoP5Klb
	 gC6l5jneALUSShE97VxC1Xij32OJJ34KdJxBz1cqVNvaiKQJEFHmwu6O6k7qJh0sUTQXo
	 XtRuWb53SYn7fP0p2vfetNIRSv2qSXKIHuZo572y54zR0GT/fRLJZGILH1bODzL5RYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0FC11F0092B;
	Thu, 10 Dec 2026 17:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922669;
	bh=06TGNpW4x3kn84YTO9TcwMRneI0Npyt5mW1BZkZL8OM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KefaRWCqGZgZzyrAHQDalhf5IDsgZayqZ3peOeyA2Zxu3vTj0n1X/nr3hqghVc1Lu
	 Iqo1DTyb5j3VHFiFLiJwK3rmBKXjwg6wvuAuNC3IBfpb2Y4o61ysZbhxjPcBIxUUSc
	 +sdM07805D8LOYzMN43FeeUBZ3SoHGnykVExiJMAqzQBz/D1eI4sKQwkDiiI1y7hie
	 utsLu6hWVi3/yfhTNJwrOsk8OAgHEHp+a8Q/H3Gu7Ssr6rszByCbvN4J5Yl63TzPIP
	 mVu7i+eAZY/IPYtSApkC5pY5UUJ42Ya2SLzu43KEcfPCa00ulm1YUxxPbu+hahiK/M
	 a0AFDW61zGCjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F2B01521DF;
	Thu, 10 Dec 2026 17:11:07 +0000 (UTC)
From: Andrea Mastellone via B4 Relay <devnull+artu72.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 18:11:07 +0100
Subject: [PATCH BlueZ] asha: Unregister endpoint when removing device
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-asha-endpoint-unregister-v1-1-8245d288c045@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqDMBAF0K0M99sBE/rMZ5dh6UcwVx0oURItB
 XHvhZ4FnB2VxVgRZEfhx6rNGUFcI+inmEeqJQSBb/3FeddqrFNU5rTMllfdcuFodWXR+/nE/po
 G3nxCI1gKB/v+6yce740dXsfxA8tIifRxAAAA
X-Change-ID: 20261210-asha-endpoint-unregister-954ec7dfe82d
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Arun Raghavan <arun@asymptotic.io>, Kyle Pepper <cochcoder@proton.me>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796922667; l=2664;
 i=artu72@gmail.com; s=20261206; h=from:subject:message-id;
 bh=JPR0rSpJ/vu+fynEC3hjkiWcUl9Y734HOZAhPFVo0ZU=;
 b=7ygoaAphzTfigbmMmvV3/3Lvo24VhnJbxFwB4v7kXUdrkvCo67F/wnYczsPE/vNzA1wW6dKxC
 Jjrkvve8zMuAKxAdaWWUJojzdLJfJblgrFjCkrLsgV0MOaHjoEapYIw
X-Developer-Key: i=artu72@gmail.com; a=ed25519;
 pk=jWLAt9/65Fgvz8ecvhTzVp77J6wfTvGJvODuF5MRSTo=
X-Endpoint-Received: by B4 Relay for artu72@gmail.com/20261206 with
 auth_id=1772
X-Original-From: Andrea Mastellone <artu72@gmail.com>
Reply-To: artu72@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrea Mastellone <artu72@gmail.com>

asha_source_device_remove() frees the ASHA device, but the endpoint and
the transport it registered on D-Bus are only removed by
asha_source_disconnect(). When the service is removed without a
disconnect callback, e.g. when a connected device is blocked
(device_block() calls service_remove() on each service), the D-Bus
objects stay registered with a pointer to the freed device, and the
next GetManagedObjects crashes bluetoothd:

  #0  get_side (bluetoothd + 0xdf0cd)
  #1  append_property
  #2  append_properties
  #3  append_interface
  ...
  #13 get_objects
  #14 process_message

Reproduced with a connected Cochlear Nucleus 7:

  bluetoothctl block <address>
  busctl --system call org.bluez / \
          org.freedesktop.DBus.ObjectManager GetManagedObjects

Unregister the endpoint and destroy the transport in
asha_source_device_remove() as well. If the device was disconnected
first, the endpoint is already gone and this does nothing.

Fixes: c26389c466a0 ("profiles/audio: Add an ASHA plugin")
Assisted-by: Claude:claude-opus-5-5
---
Found while testing a binaural Cochlear Nucleus 7 + Nucleus 8 pair:
blocking one of the connected devices crashed bluetoothd at the next
GetManagedObjects. The same code is in master.

Tested on 5.88 (Fedora 45) with this change: after the block the ASHA
endpoint and transport of that device are gone, GetManagedObjects
works, and after unblock and reconnect both are registered again.
---
 profiles/audio/asha.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
index c59324848..73f52cf53 100644
--- a/profiles/audio/asha.c
+++ b/profiles/audio/asha.c
@@ -387,6 +387,8 @@ static int asha_source_device_probe(struct btd_service *service)
 	return 0;
 }
 
+static void asha_source_endpoint_unregister(struct bt_asha_device *asha);
+
 static void asha_source_device_remove(struct btd_service *service)
 {
 	struct bt_asha_device *asha_dev;
@@ -403,6 +405,13 @@ static void asha_source_device_remove(struct btd_service *service)
 		return;
 	}
 
+	/* The endpoint and transport are normally unregistered on disconnect,
+	 * but the service can also be removed without a disconnect callback
+	 * (e.g. when the device is blocked), and their D-Bus objects would
+	 * then keep pointing to the freed device.
+	 */
+	asha_source_endpoint_unregister(asha_dev);
+
 	bt_asha_free(asha_dev->asha);
 	g_free(asha_dev);
 }

---
base-commit: 7059c22db485a2586c274a810df6489b011264b6
change-id: 20261210-asha-endpoint-unregister-954ec7dfe82d

Best regards,
-- 
Andrea Mastellone <artu72@gmail.com>


