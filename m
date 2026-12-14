Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270881;
	b=TnveWu72vAE27LPH6PAVYufaTuet2sKVAATahktJIo014wlMA1C1HYrr9MgaAQb1gWcD
	 avSmMJK7K9hECi6AQRclEE8EFrW7a0/up+YYp9S9viZXqbbJKIUYzvqq/kGMtoSxjQPt3
	 wAkKrT2tPXF1CWKkRl5tNCmHv6Wm53vqQSf9mirI2+dWEy0ICt0jAcd+aYrFMjvAXodfa
	 b08ua0GJe/iTTbNn+ZrvSEqWi8ld41aBQqwlW3ax0Zg6F+iClbhKOJnPikyvE2AKY/0X9
	 YEOpHNz7/AykmOZX1xjVsLVMRt0YiMoJY6ZwiM3v43esQCVNqDl5GSzs/1pgItFwz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270881;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4iPa6WTzPDQIOsJjj6pYYZU/Gs2zZbM2HqrYuLo5iOQ=;
	b=M+fk10BEPXGvKsKuTK79t8+XIPktcNaVKnjanuP3TiXNl3R4lASTDbItm3UoLM2AYFDi
	 KMi24Qapd2BslVrywD62GbbQDvFp5UdVLwI8wTWFahRhpUYyMUlt8bBdG8ub++oeO2uVs
	 NRdgoOc4CvdUNepxKbELNUv4uRuyfAWVyLVRR35JH/7rq4+7bWqBGiFUCkyQ2hR0PNTCB
	 fbSsAvIv9hQebY71j0Uy2/IKn/y0s74sufEyW/zYSaXlwlWyhnERlsglxc9Lm5898QmXE
	 SAxek2TXR0+ZbXogktg4wpH7YVPsXFtwXIJISFQgOfFnzktBvrUWMixZKl65euhkW7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=empyreal.works;
	spf=pass smtp.mailfrom=empyreal.works;
	dkim=pass header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=X9QwRiPJ;
	arc=none smtp.remote-ip=79.135.106.100
Received: from mail-106100.protonmail.ch (mail-106100.protonmail.ch [79.135.106.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3174E606A326
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3174E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=empyreal.works
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=empyreal.works
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=X9QwRiPJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
	s=protonmail2; t=1797270864; x=1797530064;
	bh=4iPa6WTzPDQIOsJjj6pYYZU/Gs2zZbM2HqrYuLo5iOQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=X9QwRiPJQ6mtyeMFE301hOOwtpQDh1XM4fQ5Wl0nSIG8jUnX2quJZBzHnsZEisBQD
	 8twQ9D1hCAE70xmiL1Nipbm72eCui2TcuN8kckQmbUk2uvryXHJRExIi+e5Ifqt6em
	 jqgjegfQlJE9zdhgMYv7o143zYtV5Lc7aqgQ8PYU5CG61pn8NsFZ44Eccf4Be/YzOc
	 CPgSck3+7oYQj9MzG8PNwu16hYEs9UqGPh7Rbn4vk0JAWDvzV4eu4iDSLFdwH8lXuy
	 BtlMn/+quLB+uS+yDVbsSU1+IYz00mhkcFxuPQjT5ODtiV/YeQgBaIfNSUehu+1jmg
	 50pGtIOGmKDEg==
Date: Mon, 14 Dec 2026 17:54:20 +0000
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Xiuzhuo Shang <xiuzhuo.shang@oss.qualcomm.com>, Kevin Dewald <kevin@simpleble.org>, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] Bluetooth: MGMT: Fix discovery stuck in STARTING on failed start
Message-ID: <20261214-bt-mgmt-start-discovery-c4128f6b@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: e7a09db050725eac28fd2805e6db1c572b3918c9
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
Content-Transfer-Encoding: quoted-printable

Start Discovery sets hdev->discovery.state to DISCOVERY_STARTING before
queueing start_discovery_sync(), and start_discovery_complete() advances
the state without holding hdev->lock and returns early when
!mgmt_pending_valid(hdev, cmd). If the queued start fails after the
pending command was removed, or races another hdev->lock holder,
discovery.state remains stuck in DISCOVERY_STARTING and every later
Start Discovery or Start Service Discovery fails with MGMT_STATUS_BUSY.

Follow commit 60b10121db60 ("Bluetooth: MGMT: Fix discovery stuck after
a failed Stop Discovery") on the start side: update discovery.state
under hci_dev_lock() while it is still DISCOVERY_STARTING, resetting it
to DISCOVERY_STOPPED on failure even if the pending command is gone, and
update the state before replying so a client acting on the completion
sees the settled state. Keep the -ECANCELED early return before
hci_dev_lock() because cancellation from __mgmt_power_off() via
hci_dev_close_sync() already holds hdev->lock and resets discovery state
itself.

Fixes: abfeea476c68 ("Bluetooth: hci_sync: Convert MGMT_OP_START_DISCOVERY"=
)
Cc: stable@vger.kernel.org
Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
 net/bluetooth/mgmt.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..483ed75fd98d 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -6276,15 +6276,26 @@ static void start_discovery_complete(struct hci_dev=
 *hdev, void *data, int err)
=20
 =09bt_dev_dbg(hdev, "err %d", err);
=20
-=09if (err =3D=3D -ECANCELED || !mgmt_pending_valid(hdev, cmd))
+=09/* -ECANCELED can arrive from __mgmt_power_off() via
+=09 * hci_dev_close_sync() with hdev->lock already held; power-off resets
+=09 * discovery state itself.
+=09 */
+=09if (err =3D=3D -ECANCELED)
+=09=09return;
+
+=09hci_dev_lock(hdev);
+=09if (hdev->discovery.state =3D=3D DISCOVERY_STARTING &&
+=09    (err || mgmt_pending_valid(hdev, cmd)))
+=09=09hci_discovery_set_state(hdev, err ? DISCOVERY_STOPPED :
+=09=09=09=09=09DISCOVERY_FINDING);
+=09hci_dev_unlock(hdev);
+
+=09if (!mgmt_pending_valid(hdev, cmd))
 =09=09return;
=20
 =09mgmt_cmd_complete(cmd->sk, cmd->hdev->id, cmd->opcode, mgmt_status(err)=
,
 =09=09=09  cmd->param, 1);
 =09mgmt_pending_free(cmd);
-
-=09hci_discovery_set_state(hdev, err ? DISCOVERY_STOPPED:
-=09=09=09=09DISCOVERY_FINDING);
 }
=20
 static int start_discovery_sync(struct hci_dev *hdev, void *data)
--=20
2.56.0

