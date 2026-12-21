Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862670;
	b=pWcgXYcJOhNwtZvWaf0bUV35FA6U1J1gqncqvFlnproKI4q0ZlyZoD4U95ekg6MeDxwM
	 llba+tRvL6MvplWSlblcoLJUKNN4QYLI413MtEgctNztST+Wo8NGDkaSJGL8wJeGvWLMp
	 fg7tW71+e4h8q3ExhLQTz+yypiwkQRVjCWo3gg/g1JjAL0MNiAg3N5pZ/y6+mOlR4JQX6
	 dbN38tWQGnNW5bN4KMFsbUPhArhjg2JkNjallfqrFGR4XTnbMSeLIPWqMwQPwfiL9B4JZ
	 TkEN9xQGrT1HxUhX0pBQbOXu5whUJuqItWxM7CrPcOQ5+bz8pWMyfUMxwfVMjZFNQ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862670;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ln50yZnaMrN11OfIVxZ3EVNU3v04D2C2M0Y+d8aGWBs=;
	b=NWV+d/C7YYwSVJZx32TLHpdVTuIM8ouX90MRqE/sFMNQigZAkfG5QM+7TvT/mA7simyr
	 hKLn15bot/wx02HC+yqoDGvbefAJ/Yjn9bPxgwiuNPT6LcqTrs4XaFMTQPtJNbvxYNk+v
	 7O5F4U34HLTdtIsbnvPVSfP8S1GtO5pcDVKr0UbSq9NjoEJerPwuTBGSB3oMOpylCY4vP
	 NwfG4o3ZYWLwEhTzJdEioJu8R1iZrKWBB1+ioQFKkugTYd36xoT3uH7Y3zDbGxnnV0uEN
	 yYiDEg73xrTvXUTPjwDJSftVDuKIeXeN5tLtYh/q6fgzpT3eSJ3nPJy7ORLcf1dKCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=empyreal.works;
	spf=pass smtp.mailfrom=empyreal.works;
	dkim=pass header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=Z8uqOyP5;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F2C606A31A;
	Mon, 21 Dec 2026 14:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=empyreal.works
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=empyreal.works
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=Z8uqOyP5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
	s=protonmail2; t=1797862656; x=1798121856;
	bh=Ln50yZnaMrN11OfIVxZ3EVNU3v04D2C2M0Y+d8aGWBs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Z8uqOyP5aQ1rIk9cfuWLwkQES4KeuiSreuGzX5/HaAF6sbUdnmJC9GfdXEuSyK7S/
	 tgD99u4HXhtMGnGRVPFRWdK5VDjjop/aM97LWKCpdT3ZP/LZjZieEoIdcI7uOJMIRM
	 Ihe43iq2mnTmUjS+0FfcJx1d///qpk4dFoMTUuJLc/IvVxynNxURWzpfYbLy8ihJuC
	 1iVa5H1/0sI8hketr6yh5pYuGNYlqX+I81K6+xOHBoPZOpjtq7YyVRZEn2Gq0iKHJL
	 J1DBoO8Bnb1FP0TOVK9BP5wUjimVLtDm6G/g9XDBvQAHFoI7QXYUEaJ7bWRcIua3qY
	 v+i5Asg/X0xVA==
Date: Mon, 21 Dec 2026 14:17:30 +0000
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Xiuzhuo Shang <xiuzhuo.shang@oss.qualcomm.com>, Kevin Dewald <kevin@simpleble.org>, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2] Bluetooth: MGMT: Fix discovery stuck in STARTING on failed start
Message-ID: <20261221-bt-mgmt-start-discovery-v2-9b41e2d0@empyreal.works>
In-Reply-To: <20261214-bt-mgmt-start-discovery-c4128f6b@empyreal.works>
References: <20261214-bt-mgmt-start-discovery-c4128f6b@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: b76566ce3ddcffa9257e3d0eaec2a2c66946603a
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

start_discovery_complete() updates hdev->discovery.state without holding
hdev->lock and only after sending the command completion reply:

- For BR/EDR inquiry, discovery.state remains in DISCOVERY_STARTING
  until start_discovery_complete() runs. Replying before setting
  DISCOVERY_FINDING lets a client that immediately sends Stop Discovery
  observe DISCOVERY_STARTING and fail with MGMT_STATUS_REJECTED.

- For LE and interleaved discovery, le_set_scan_enable_complete() moves
  discovery.state to DISCOVERY_FINDING before start_discovery_sync()
  returns. A concurrent Stop Discovery or scan completion can advance
  the state to DISCOVERY_STOPPING or DISCOVERY_STOPPED before
  start_discovery_complete() runs, and the unlocked post-reply write
  then clobbers it back to DISCOVERY_FINDING, leaving discovery stuck
  and rejecting later Start Discovery requests with MGMT_STATUS_BUSY.

Match stop_discovery_complete() from commit 60b10121db60 ("Bluetooth:
MGMT: Fix discovery stuck after a failed Stop Discovery") on the start
side: update discovery.state under hci_dev_lock() before replying, while
keeping the -ECANCELED early return ahead of hdev->lock because
hci_dev_close_sync() already holds hdev->lock and resets discovery to
DISCOVERY_STOPPED. Move to DISCOVERY_FINDING on success only while still
in DISCOVERY_STARTING, and reset to DISCOVERY_STOPPED on failure from
DISCOVERY_STARTING or DISCOVERY_FINDING (when simultaneous interleaved
discovery enabled LE scanning before BR/EDR inquiry failed).

Fixes: abfeea476c68 ("Bluetooth: hci_sync: Convert MGMT_OP_START_DISCOVERY"=
)
Cc: stable@vger.kernel.org
Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
v2:
  - Check mgmt_pending_valid() once at entry instead of twice so the
    completion reply is sent and the pending command is freed on the
    normal success path (fixing mgmt-tester "Stop Discovery - BR/EDR
    (Inquiry) Success 1").
  - Also reset DISCOVERY_FINDING to DISCOVERY_STOPPED on failure when
    simultaneous interleaved discovery already enabled active LE scan
    before inquiry failed, and describe the concrete state races in the
    commit message.
 net/bluetooth/mgmt.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 51dea11b269f..bb4e66c318bc 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -6282,12 +6282,27 @@ static void start_discovery_complete(struct hci_dev=
 *hdev, void *data, int err)
 =09if (err =3D=3D -ECANCELED || !mgmt_pending_valid(hdev, cmd))
 =09=09return;
=20
+=09hci_dev_lock(hdev);
+
+=09/* Update the state before replying so a client acting on the
+=09 * completion sees it, without overwriting a concurrent Stop Discovery
+=09 * or scan completion that already moved past STARTING. On failure,
+=09 * also reset DISCOVERY_FINDING in case simultaneous interleaved
+=09 * discovery enabled LE scanning before inquiry failed.
+=09 */
+=09if (err) {
+=09=09if (hdev->discovery.state =3D=3D DISCOVERY_STARTING ||
+=09=09    hdev->discovery.state =3D=3D DISCOVERY_FINDING)
+=09=09=09hci_discovery_set_state(hdev, DISCOVERY_STOPPED);
+=09} else if (hdev->discovery.state =3D=3D DISCOVERY_STARTING) {
+=09=09hci_discovery_set_state(hdev, DISCOVERY_FINDING);
+=09}
+
+=09hci_dev_unlock(hdev);
+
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
2.56.1


