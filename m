Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138402;
	b=bhxVVTnyMeTxWUKaadx1AsWlkFesktVXQhTs8PKleRn+WRKGuYzckeqrVyiua1yC7NMG
	 MoO8qfkWoHHwxildpHJvQ+szilFtikzWPpKo9dqbv/gtzD1LG3aEUVEsIR+8WZVlFnhAS
	 6VWUi+GZLPmONa+LNFhYflZLr/BO+5NPabDyZor9eMeGXPOjwwSj/ixMAIeQB7JOfrjXf
	 3Ks8v8u2IceMDRPWFuDKbntJg0x094JWEoZrMv3h0NGI+t00cMnXFDXinp4h0yVMNuL0O
	 Amn1L/5csFCnGGPWiTnOifPUysaCxdA5VsOHNLOZSuoPUiiToEzqOIxmaUJSKo/eXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1wWHiA/YHqTMiQVavEX4Z3pqrC/cFoVXmtLkTinf3Mg=;
	b=rmtGy+lNsw1tCvAw7CxbOu3PYFFe7ibHH9QsbOKLw/hqJkkSHppIj6EGhHvrPEV7vfW5
	 IaQcBlJD+DKGp6/wMalIHb0b6ahzycT4WxZysz6B4D+uJiPG3e4ZAIvo4gPujNHVZRz0W
	 gCGFo2BTyRp0eDOpG6MIlTvdgDkV2zqji5kNXORuzVQz93Lfod1Amezeec26WAOyJgw4Y
	 j64rR8TsRnWPRpndzEbzqbXLepwI9Nehc7wZpaimKlv6qVPtU1OQEkV5sX7d2G+tvSebS
	 eVaMErPhCqGeRkRPzWDG2fP/2zGerjN8b1qnQrRs6zgsfYAGvnpH7Zpv/dKn4DcP7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSgFbESB;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6E8606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSgFbESB
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso3045134241.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138400; x=1796743200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1wWHiA/YHqTMiQVavEX4Z3pqrC/cFoVXmtLkTinf3Mg=;
        b=JSgFbESBHUH6zTu0BvnlPqDAn2aj1ZvBaxdMr3MgouDi8hcM2LKvgYHNkwS+FuI+A0
         ZOr8wrs+DcLOLxD3a+Kn/WQUqr7B+gDOdNSrYQkbd1zfYTDDRVk1t4UI77K/zkf+9VcK
         w9Yv0Vw5GQWTmp9fw7M9phX50Ij/wOLyQ8MKcHgVyxJ83n0K5EjOwsxyoraXVUL+tHnx
         k3BKFoCuiJjIBvfvhwFAE5g2ZDBkqHkEmt0L7nh2CRWS49N4flQOoDdMpMZO3g3EduSa
         Txx+WVKJI0WUO0g80BAzgQ5WBWjYQTtkxUyEXaa8DMHjC7yXhGP7fWPR6xKqF4c9fGCP
         GhjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138400; x=1796743200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1wWHiA/YHqTMiQVavEX4Z3pqrC/cFoVXmtLkTinf3Mg=;
        b=jlU7eXgP8JJIEJEufLkH8kQDbQrKRuoM5ZnYGFjoZbIojkJqWGeo9F/NV27ZSpl4bQ
         UpHtxT1qyHRQ8fjvoB9sD4DFIHJ+Hrui0hVeAZK7J2WUw1+8hyE/TO7p5KGWl4MoL9AA
         FVCUg6jazzPbcdzItdsyxpMQHje5I5N7lB8gjL3e9rRlFKmDRkpkgAvgYFGSQexbC+Oz
         0YHT1FOo0Z5boE9VPMd9JXCmGMCE8tEi++PnqkTdRLcDsUgvv4PwgpK7AfRP5StssyG4
         qHwIGxLTKUQ0gGjTXGQZPY6YYCgSAtFK6mv3/hiA16N5fKZTQ4Xd8pRh5C4uN9QY2Eb3
         ns7Q==
X-Gm-Message-State: APuU4Z9whUZ+2J3sXXqZ4Erms1n9P40eHaQ83kLtLbvvVySQRurdI+ld
	yYKgI5ec5F173sYmb13o8oLQLvpY3DqEwoZSlfhj/3hdhG3lpaKMWKzi2YjBpL6tLdw=
X-Gm-Gg: AZFdTZd/Wo68azAHk4SnWUrzd3gqiK342/DRs5RnJnX8nUKini71pOk4sikOPogjSk3
	z0mS76GCKLnQ0iyGlqDg5wJ5ooNCqfKPqxEB8F+GkYiLrfYRIi48iG/Y5h0CU7roYlKI4Qy/45Q
	mJoy0bvx/TzKLIOx4PjqCf9F3yoifNJrt5D0NpBZ4l2pBvSXtnw/h7kQ2EJqFG/OWFI92mvqW+1
	cWaS8/EzLX1DMgJIVMiF0Vd9nVwIWWyyeXXDqaTO8SPEyR4SXdttDUHZFlTLUHV0eMbioNjYBlM
	iEumr+bGsrpimAE2xr1YVhcesiNZYIulwsH8gZXPQut+hpAPMYrp2npBC0NVTbbJ5QAi0n+xYAo
	9A0kvYCNaW2LFObgpHr9BjQTRA/Ryn+AgsQSI1KKPhnEr8H7On9fnhDslG+mTMBS2JuWRlxm8n7
	raXFPFfnS32RI0lyLXWpD5vxyzNyyFLfc8rx7s9wtp2a30gKCvVBsmYKm1dU9yhQXqfVaCFFXv2
	1tARwh5UZ7fTF3xs85L1yi4glMZe1tIovWUkM3vAAbVaVNj2aZ1Ry+qud0jZvC9htTvsWvSPTmQ
	1zadBkp8Er3PuNewFJAFdH0KD5NqxZ3WtVOHLTYLR25WOJczHSP3WhBRoykCeOiNLlvF3JIbtH3
	jzISmS9S9PfFAtDpe6zApLFNuU3qyyIg8/MObvpSgnoi5DPAEyLhUewONM3bsdwVE7typooe/0Q
	TG6CM=
X-Received: by 2002:a05:6102:5cca:b0:785:c39b:6a1 with SMTP id ada2fe7eead31-7d7393a114amr20781719137.6.1796138400045;
        Tue, 01 Dec 2026 07:20:00 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7b12eb7sm38796000137.0.2026.12.01.07.19.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:59 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 0/6] L2CAP: Fix channels being established with insufficient security
Date: Tue,  1 Dec 2026 10:19:52 -0500
Message-ID: <20261201151958.1111284-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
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

l2cap_security_cfm() lowers the security level of a channel to the one
of the link when encryption completes, and accepts channels waiting for
the security to be met as long as the status is success, so a channel
can end up established, or be offered to a listener using
BT_DEFER_SETUP, over a link that doesn't meet the security level it
requires, e.g. if the peer disables encryption while the channel waits
for userspace to authorize it.

The first patch disconnects the link when the encryption key size
couldn't be read or is too small, since the upper layers were only
notified of the error, leaving the channels already established open over
a link that is no longer encrypted.

The second patch fixes deferred LE Credit Based and Enhanced Credit
Based channels being disconnected by their timer once accepted, since
they were moved to BT_CONNECTED without stopping it.

The third and fourth patches fix the handling of Enhanced Credit Based
requests when only some of their channels are refused, e.g. when the
listener limits the number of channels: the response accepts the
channels that were authorized instead of rejecting all of them, and the
socket of a refused channel is no longer leaked. The refusal done by the
fifth patch relies on them.

The fifth patch makes l2cap_security_cfm() compare the security level
of the link with the one required by the channel, which is now kept
apart from the one of the link in min_sec_level: encryption completing
below it is a downgrade, so the channel is no longer lowered to match
it but disconnected, or refused if it was still pending, and the link is
disconnected if the channel is a fixed one since it can't be
disconnected at L2CAP. Channels waiting to be accepted or started only
proceed if the link is encrypted and meets their security level, and
deferred LE and Enhanced Credit Based channels are refused when
userspace authorizes them if it no longer does.

The sixth patch makes a BR/EDR channel visible to the listener only
once it is offered to it, after the security is met, instead of as soon
as the connection request is responded as pending, so a listener that
accepts without waiting to be notified can't authorize a connection
while authentication is still pending.

The tests are sent to the BlueZ mailing list as "[PATCH BlueZ v4 0/6]
Add tests for security of deferred setup".

A channel requiring a security level that pairing can't provide, e.g.
BT_SECURITY_HIGH when the IO capability is NoInputNoOutput, is now
refused instead of being connected with the security level the link
ended up with.

v10:
 - Add a patch stopping the timer of deferred LE Credit Based and
   Enhanced Credit Based channels once accepted, which disconnected them
   after being established.
 - Decide whether each channel of an Enhanced Credit Based request is
   accepted only once, when building the response, and derive the result
   from it, instead of counting them first, which could disagree.
 - Only set the security level requested with BT_SECURITY once it is
   accepted instead of restoring it if it fails, so a transient value is
   never seen by the other channels.
 - Disconnect the link when a security upgrade requested for a fixed
   channel fails, since it can't be disconnected at L2CAP.
v9:
 - Decide per channel whether the response to an Enhanced Credit Based
   request accepts it, so it always has as many destination CIDs as the
   request even if a channel changes after the result was decided.
 - Don't delete a refused Enhanced Credit Based channel before the
   response of its request when it is closed again, e.g. by its owner or
   its timer, and refuse an accepted one that is closed before the
   response instead of disconnecting it.
 - Only leave alone the Enhanced Credit Based channels accepted and
   waiting for the response in l2cap_security_cfm(), so outgoing deferred
   ones in BT_CONNECT are still refused when the link doesn't meet their
   security level, and don't include those in the request of the others.
 - Check the security level when authorizing any deferred channel, not
   only LE and Enhanced Credit Based ones.
 - Disconnect an established channel whose security upgrade failed
   instead of leaving it suspended.
v8:
 - Add a patch disconnecting the link when the encryption key size is not
   valid, which was sent separately before.
 - Only count the channels the response of an Enhanced Credit Based
   request includes when deciding its result, since idents are not
   unique among the channels of a connection.
 - Kill the socket of a channel without an owner from
   l2cap_sock_teardown_cb() instead of tearing the refused channel down
   early, which left the channel in the connection without a socket,
   covering the sockets never accepted as well as the ones released.
 - Refuse the channels in BT_CONNECT whenever the link doesn't meet their
   security level, not only on a downgrade, so they are also refused if
   the connection request was already sent.
 - Make all the channels wait while the link is waiting for the
   encryption to be enabled instead of only the pending ones.
 - Don't disconnect the Enhanced Credit Based channels accepted while the
   response of their request is pending on a downgrade, since the peer
   doesn't know about them yet, refuse them in the response instead if
   the link doesn't meet their security level by then.
v7:
 - Add a patch fixing the response to an Enhanced Credit Based request
   rejecting all of its channels, including the ones accepted, when only
   some of them are refused.
 - Add a patch fixing the socket of a refused Enhanced Credit Based
   channel being leaked when the others of the request are still pending.
 - Authentication completing before encryption is enabled is not
   considered encryption being disabled: channels in BT_CONNECT and
   BT_CONNECT2 wait for it, and fixed channels are not disconnected.
 - Also refuse outgoing channels in BT_CONNECT on a downgrade when the
   connection request was already sent.
 - Restore the security level requirement of a channel if setting it
   with BT_SECURITY fails.
v6:
 - Evaluate the requirement of the channel in l2cap_security_cfm() after
   taking chan->lock, since it can be changed by setsockopt() meanwhile.
 - Treat encryption being disabled as a downgrade for fixed channels,
   since l2cap_check_encryption() doesn't handle them, and don't resume
   channels the link doesn't meet the security level of.
 - Also refuse outgoing channels in BT_CONNECT on a downgrade.
 - Close a deferred channel refused when userspace authorizes it with the
   channel kept locked, so it can't be authorized by another thread
   meanwhile.
v5:
 - Require the link to be encrypted for channels above
   BT_SECURITY_LOW, since the security level of the link is updated when
   authentication completes, before encryption is enabled.
 - Disconnect the link if a fixed channel is downgraded no matter its
   state, so one still waiting for security doesn't bypass it.
 - Keep the security level required by a channel in min_sec_level
   instead of comparing with sec_level, which follows the one of the
   link, so channels that only asked for BT_SECURITY_LOW, like SMP, are
   not considered downgraded when the link is paired again with a lower
   security level.
 - Refuse deferred LE Credit Based and Enhanced Credit Based channels
   when userspace authorizes them if the link doesn't meet their
   security level, instead of closing them from l2cap_security_cfm(),
   since rejecting an Enhanced Credit Based channel deletes the others
   of the same request.
 - Refuse deferred LE Credit Based channels in l2cap_security_cfm() when
   the link doesn't meet their security level.
v4:
 - Disconnect the link instead of the channel if a fixed channel is
   downgraded, since it can't be disconnected at L2CAP.
 - Call chan->ops->close() when a channel was deleted by the downgrade,
   so its socket is not leaked, and also refuse deferred LE Credit
   Based channels in BT_CONNECT2.
 - Only start channels in BT_CONNECT if the link meets their security
   level.
v3:
 - Don't use l2cap_chan_check_security(), which may start
   authentication or encryption, compare the security levels instead.
 - Treat encryption completing below the security level of a channel as
   a downgrade and disconnect it instead of lowering its security
   level.
 - Only let accept() return children in BT_CONNECT2, as
   bt_accept_poll() does.
v2:
 - Drop BT_SK_ACCEPTED and the changes to l2cap_sock_defer().
 - Add the second patch for listeners accepting while the security is
   still pending.

Luiz Augusto von Dentz (5):
  Bluetooth: hci_event: Disconnect if the encryption key size is not
    valid
  Bluetooth: L2CAP: Fix deferred LE channels being disconnected once
    accepted
  Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is
    refused
  Bluetooth: L2CAP: Fix leaking sockets released before their channel is
    deleted
  Bluetooth: L2CAP: Don't offer deferred channels before security is met

Mohammed Alquraini (1):
  Bluetooth: L2CAP: Fix accepting channels with insufficient security

 include/net/bluetooth/l2cap.h |   7 +
 net/bluetooth/af_bluetooth.c  |   6 +-
 net/bluetooth/hci_event.c     |   8 ++
 net/bluetooth/l2cap_core.c    | 262 +++++++++++++++++++++++++++++++---
 net/bluetooth/l2cap_sock.c    |  66 +++++++--
 net/bluetooth/rfcomm/core.c   |   1 +
 6 files changed, 321 insertions(+), 29 deletions(-)

-- 
2.56.0

