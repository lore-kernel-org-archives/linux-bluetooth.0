Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798869521;
	b=FFVHWpI1hTrxpLy3hY7WR1DP8r1YP8QskscVcZsMcqgckGJTaETjPbTY1/+abVylFJdD
	 G0vsXG0vQOCB9EJP2YpeRZ8V8ZZETkdQ4gcGBoF1yy7U+Y6outM1iXTcrrlLD2rc9InOV
	 /qCgEa+wxbw1Rs6zs1S4VreIG8mkqyf4OhPXkveyscBx1xSRbrMKoi7NbBgisJocgRedp
	 769eADfJrZhqmzZd/Ev6AywoMkedij/bHvpAwkK0PJKPkOq/IFOaBmGjUNUrfYRmfzERF
	 DNSlXo6B7U8gD7L9CsDX/ui5BE9huD9cqCfQq3wxM3j75FiqOYFUYZp+MOoy4lYToFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798869521;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=JbUgBFBZvVWW57uDjLernuJu1OAErCURhiYQutt5i8s=;
	b=BMun1s8HV/1Mzs6gZZyyt48waDX9GrUVaet7JNLWeXM2LndDHeLaZoQ2tjRQRmHBU/TB
	 LE9/PQYOlWPyek+8QaHqSh3sFNNSG+5zafyh9bbnnWIKgsIwGIATHWaZjzT+D3w/3GtB/
	 L44TalXgmkQXfdRYqNTCc4WUdstCF+tfxdzQBa/ycC4yZrdr8VHbt9Kg+oC4Y4Dt0cIya
	 HxXEtEM4mRqFyBYPBYckHjohQ9FFcx1Lnzgo7vHtwZFYU1VT5/vznwVQT/mFVIGkFNx7t
	 67EZtYgvupx8cMnXXy+L/5c+zhneqQjE2WrHHHtI06ICMGIYkGSV0aL2XsPw9nzAFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alanhan.org;
	spf=pass smtp.mailfrom=rsend.alanhan.org;
	dkim=pass header.d=alanhan.org header.i=@alanhan.org header.a=rsa-sha256 header.s=resend header.b="Fj//o59s";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="cvUHFej/";
	arc=none smtp.remote-ip=54.240.48.56
Received: from a48-56.smtp-out.amazonses.com (a48-56.smtp-out.amazonses.com [54.240.48.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61614606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 05:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61614606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alanhan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.alanhan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alanhan.org header.i=@alanhan.org header.a=rsa-sha256 header.s=resend header.b=Fj//o59s;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=cvUHFej/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=alanhan.org; t=1798869520;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=2jK9hXjFMZelCh+5KCvLc0NDZJMdcrprWEEagC2JspY=;
	b=Fj//o59sUVj/HzlCLT9bnZY4HOjCo4TLwpvkgqoAPQr9kFd6fkIqoVqi/xJkYRmI
	iDrlLDsv0g22FmQHERDtO8EDcV5cEFecozKqVg85zjvzKMUdIA5vdDssaiQHORxnsdT
	NqkcshFDcHqFWMkNfJ0sfiEbJzllsIHPxMiBE5NY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798869520;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=2jK9hXjFMZelCh+5KCvLc0NDZJMdcrprWEEagC2JspY=;
	b=cvUHFej/+PlSn0nLTYWcSM/GHBGsYTfbzU+VWCPlWrOUfl9jso35hcH432Q6AgeO
	TG1mgT34gaINIRCj4125i4Px0ULHj6lV4MWT1es+Vh/Pe6k3ymJe7GehWq//6aaNOef
	/itb7NR2/yv0ijMx9U9udMishLX5q/AQxUP3XJwQ=
X-Mailer: git-send-email 2.56.1
From: Alan Han <mail@alanhan.org>
To: linux-bluetooth@vger.kernel.org
Cc: Alan Han <mail@alanhan.org>
Subject: [PATCH BlueZ] adapter: Ignore duplicate disconnects per bearer
Message-ID: <010001a2d4fa8f8c-533e50c7-43fe-4251-8a98-4d0081532c85-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 2 Jan 2027 05:58:40 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.vgFXeSiVAt85GvfAmBVNT+6EzY7IJhDkXKFYpe4AC6OSZFitnVkZWhhNHfdAxX0OyTrlG12MGuIKmfQHgjCVheXJ5Kh2pOdeL/Uw/ghMs4hDUC5pskvI6gEHDkfwgKCPANbxf49hQXifap5BFB8RSiwWinWLqMkqzAYfR1RypOo=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.48.56

When a local MGMT_OP_DISCONNECT produces both a command complete
response and a MGMT_EV_DEVICE_DISCONNECTED event, dev_disconnected()
runs twice for the same bearer. The second call logs "No matching
connection for device" on single-bearer links and invokes
disconnect_notify() a second time even on dual-bearer links.

Skip disconnection handling for a known device when the reported bearer
is already disconnected, and only notify disconnect listeners when an
active bearer connection was removed.

Fixes: 396b3b62c9c1 ("core: Add API =
to monitor device disconnections")
Assisted-by: Antigravity:Gemini
---
 src/adapter.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+),=
 5 deletions(-)

diff --git a/src/adapter.c b/src/adapter.c
index c0afb97f7..40174efa7 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -8100,7 +8100,7 @@ static bool link_connected(struct btd_adapter =
*adapter,
 	return connected;
 }
=20
-static void adapter_remove_connection=
(struct btd_adapter *adapter,
+static bool adapter_remove_connection(struct=
 btd_adapter *adapter,
 						struct btd_device *device,
 						uint8_t bdaddr_type,
 						uint8_t reason,
@@ -8115,9 +8115,12 @@ =
static void adapter_remove_connection(struct btd_adapter *adapter,
=20
 	if (!g_slist_find(adapter->connections, device)) {
 		btd_error(adapter->dev_id, "No matching connection for device");
-		return;
+		return false;
 	}
=20
+	if (!btd_device_bdaddr_type_connected=
(device, bdaddr_type))
+		return false;
+
 	device_remove_connection(device=
, bdaddr_type, &remove_device, reason);
=20
 	/* Requests of a link that =
connected meanwhile are not cancelled */
@@ -8126,7 +8129,7 @@ static void =
adapter_remove_connection(struct btd_adapter *adapter,
=20
 	/* If another bearer is still connected */
 	if (btd_device_bearer_is_con=
nected(device))
-		return;
+		return true;
=20
 	adapter->connections =3D =
g_slist_remove(adapter->connections, device);
=20
@@ -8139,6 +8142,8 @@ =
static void adapter_remove_connection(struct btd_adapter *adapter,
 		if (removed)
 			*removed =3D true;
 	}
+
+	return true;
 }
=20
 static void adapter_stop(struct btd_adapter *adapter)
@@ -9141,13 +9146,18 @@ static void dev_disconnected(struct btd_adapter =
*adapter,
 	if (device) {
 		bool removed;
=20
+		if (!=
btd_device_bdaddr_type_connected(device, addr->type))
+			return;
+
 		/* The device connected again before this was processed: its
 		 * pending requests belong to the new link.
 		 */
 		reconnected =3D link_connected(adapter, device, addr->type);
=20
-		adapter_remove_connection(adapter, device, addr->type, reason,
-						&removed);
+		if (!adapter_remove_connection(adapter, device, =
addr->type,
+							reason, &removed))
+			return;
+
 		/* No need to continue if device was removed from the adapter,
 		 * as it will be freed and the disconnect notify will be called
 		 * in the device free callback.
--=20
2.54.0 (Apple Git-157)

