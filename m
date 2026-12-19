Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660133;
	b=iDwwpiFVbKCDZY3KBUw0me3m1qMWmGoAgh8LXqrwr9BmGmJ3Homd79YEGOgAeBSBf7GB
	 9uSLJBdGD8k8xNMYhHc+4nmsYZQoPaC8OBvCPAc50q7cfAFkkRCP1hq0ts/lCXT0BvL5T
	 TjGhgdr+5laV7deKWI/wSTuJmIuFqIKp6wAbgtHIgXOItTuKvFqPePPaNSiET+XhlxW3Y
	 k4+IdtgXs+TmdCxaweC2rorGd7mLPxF+C3hm+xlv0792FCNkL6zpyqzC/c7Q6qsUHx+Dm
	 SMGxb4JSke3v8ybbibd54fbgJzaeYzioGZ791a0oM0861jnKb/fPHQ+77mQIxC/qOSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660133;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yMksGOTBnqempFEzK5CqWgtHanD+H4KDzvpJMrj+bLQ=;
	b=1KRUHawmXMYxwCBEIQ0jpo0KdpKq0hwQMtk2JNR5GfH/THqvCHW9IVNmB2KNSpzVXi9p
	 sFhtVWRr2FN8FxHe9IvWEAxwfwrKUFkGjDdqt2l9aWQvjfFCAMclkkHn2TWOVa4rwW451
	 0W0TgXxblHH4lucG1bBQ10mBglgaecIgygrqfDgZKT428sCQHpCZ24S39nnnVutnfWPy1
	 CQJfw8QhFbnd7XL1KFdvEsJKN55SCFBOZWIQ0/797QhsvksxImkHly4rhcQniFzRzSzyg
	 tGY3/nTjBzak9x9IaPwcQpPxlPcjW+8K6M+vSkA1rIYgig8SoCUWAQSP1oOIyZdmqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=pjetcqanrvdlrnvbkzwitkhcfq.protonmail2 header.b=O6S26sTG;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03764606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 06:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03764606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=pjetcqanrvdlrnvbkzwitkhcfq.protonmail2 header.b=O6S26sTG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=pjetcqanrvdlrnvbkzwitkhcfq.protonmail2; t=1797660130;
	x=1797919330; bh=yMksGOTBnqempFEzK5CqWgtHanD+H4KDzvpJMrj+bLQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=O6S26sTGZlMv8UURCnZ6+MwcUE7LFiJVeJOPgYShU9dEVD/+hBnjWSnKM/sYTMUgs
	 8+OrU3pXFZPkB+SFHVQO44M6LrjGgVy8FW9vnlO+9Ig1ZUke8covwH+Jm/xCRA87VR
	 N4e3S5iE30UUE3drqKPG8lIOqOpMs/DrO4QZ2tHkXZqNWYnMkRF8EjYC1etX2DVynn
	 /b7pxMx3Ir6IMR4F2jMyZL8M6jHklEU4UDyB8Td+yET3iQ4+Z9UmxfAZOr/diNaJis
	 atlE+UCC+Nui0HzbGnpWVJIVw7I1dIUFMFjGlCjjZiW3zMSC6wVfwAS6hu0VmM18er
	 Y64h5+VcthLeg==
Date: Sat, 19 Dec 2026 06:02:07 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH 0/2] Live LE interval requests and MT7922 PHY selection
Message-ID: <20261219060120.116861-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 155303f8041b602035de36db89b69a06b400836d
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

Two changes for review. The first gives BlueZ a way to request the
streaming interval without storing a short timeout for the next ACL.
The second tries early PHY selection on eligible MT7922 central links,
where ATT and CoC share the same PHY. The opcode is provisional.

In one MT7922 trial with two Nucleus 8 processors, both LE Set PHY
commands completed at 2M in both directions before the first CoCs
opened. Both active links reached 20 ms with latency 5 and a six-second
supervision timeout.

Related BlueZ discussion:
https://lore.kernel.org/linux-bluetooth/cover.1797037665.git.cochcoder@prot=
on.me/

AI assistance: gpt-6.2-sol

Kyle Pepper (2):
  Bluetooth: Add a management command to update the active LE interval
  Bluetooth: btmtk: Request LE PHY update on MT7922 central links

 drivers/bluetooth/btmtk.c        |   6 +-
 include/net/bluetooth/hci.h      |   7 ++
 include/net/bluetooth/hci_sync.h |   1 +
 include/net/bluetooth/mgmt.h     |   7 ++
 net/bluetooth/hci_event.c        |   3 +
 net/bluetooth/hci_sync.c         |  60 ++++++++++++++++
 net/bluetooth/mgmt.c             | 118 +++++++++++++++++++++++++++++++
 7 files changed, 200 insertions(+), 2 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
--=20
2.56.1


