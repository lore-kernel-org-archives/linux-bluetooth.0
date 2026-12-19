Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660528;
	b=wGSCilbApL5PCoG+xHbwyn6zoLGASCjPCRQB7oItWhN9HKCfx0DpqKeyGQiU9HeqQs/X
	 pS+uwwTZHkSJZH03c7pwF7yMVNXFbccW/Aif+lXAYwO70vQafiNWJaItc9Zjx3Hrp7Jm6
	 nQtI/lgIvDh2Qvq/ULLM0JWHxtaxBlvacdAmqhwczLIzCJckstaYTV5Y604wuZzBtC8/h
	 QJWqWiF4PB5/4gS2eb7wXirx5UF/a+zFbjQc0e94Cfn8MiVwa3XYryU0gSOtajm++hRcj
	 IuP9aBqQyEEs5KTr8h2JjmUMzzGf2FdlPxryaWqieyhPD2qGO435leA2SasyDJbxlAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660528;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zbpKf8OuL5gsi/jhK3tanBVNpF1SOoV4Qmj8EqDU7qI=;
	b=25+LbhURF0Ljk7+8HJhXtd/bdRbzVrGAdre5Rw2Nnfkpz73MQAC6ekOVkg/c34vzOYge
	 NgfIO0TdHKdhGylceWsWwnoo785N7TrjhuqoGCYY3v9TNHgGw36ZP/XXIOT/jXtTgPpx2
	 amEp2WCQyyzkHju9+oIp39loNvSesmL5ReKpEL/lZUWiiBLv4Hg3Q7ffad+Rc8nQPe82b
	 Yk/ZtrA7bjxNij7xn1FZOBB4NrcDCPFYSBTK2TUgpJWfbc9aPK8/eDj0ejqio4A7Qmd26
	 tk0tOdn9GjHmY1/0bAZYJLEFKciwBc5NN3j8y7h3pBvgz8HrIl3EQjkmRRq4dm+Ec4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=n4fr4rex3vhubi2m45oyomujky.protonmail2 header.b=iS5lp9WL;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE041606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 06:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE041606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=n4fr4rex3vhubi2m45oyomujky.protonmail2 header.b=iS5lp9WL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=n4fr4rex3vhubi2m45oyomujky.protonmail2; t=1797660525;
	x=1797919725; bh=zbpKf8OuL5gsi/jhK3tanBVNpF1SOoV4Qmj8EqDU7qI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iS5lp9WL7lpdOsY5I4IVSJYOmAQXfqcOA5RRrwKSaO9x+MtpW6BXw3/QbXRc6jbw/
	 SgnFRekDWeHDuh40KYGOH8H6McHTW78Vc/fGvH+t7j0OUFwYxIDIzVgNFGHpV/ffkA
	 SFVDHqrzq9uN4KmDi1JdC33PltRrgntOiZkiN9kZZNu9sarFKYLlmROrMFHEdZccQf
	 SrJOImV9hhyFLFI4qsNGXgS2Audou/87o8uZPXf4llwSAdFCjptt5ot0/KgEdVMaYS
	 HncZrnIuGOSJAoxEiz7LEcN4qb1maOWJTRAEjnWmxRlFKQ3cuzvg+x+b9BtVZFFeJo
	 nthMygUFcjA0w==
Date: Sat, 19 Dec 2026 06:08:41 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH BlueZ v3 2/2] profiles/audio: Leave ASHA link PHY selection to the kernel
Message-ID: <20261219060757.157042-3-cochcoder@proton.me>
In-Reply-To: <20261219060757.157042-1-cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me> <cover.1797037665.git.cochcoder@proton.me> <20261219060757.157042-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: c68b98dd33c9f8bf0df667b48b6ae8dd302929ee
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

BT_PHY changes the LE ACL shared by ATT, CoC and other profiles.
Drop the PHY request before ASHA START when testing the companion
kernel's MT7922 link setup change.

Assisted-by: Codex:gpt-6.2-sol
---
 profiles/audio/asha.c | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
index f15cc15..bfb2adf 100644
--- a/profiles/audio/asha.c
+++ b/profiles/audio/asha.c
@@ -136,8 +136,6 @@ static void connect_cb(GIOChannel *io, GError *err, gpo=
inter user_data)
 =09struct connect_data *conn_data =3D user_data;
 =09struct bt_asha_device *asha_dev =3D conn_data->asha_dev;
 =09GError *gerr =3D NULL;
-=09uint32_t phys;
-=09int fd;
=20
 =09if (err) {
 =09=09error("%s", err->message);
@@ -155,15 +153,6 @@ static void connect_cb(GIOChannel *io, GError *err, gp=
ointer user_data)
 =09=09g_error_free(gerr);
 =09}
=20
-=09/*
-=09 * Allow LE 2M with LE 1M fallback. Older kernels may lack BT_PHY.
-=09 */
-=09phys =3D BT_PHY_LE_1M_TX | BT_PHY_LE_1M_RX |
-=09=09=09BT_PHY_LE_2M_TX | BT_PHY_LE_2M_RX;
-=09fd =3D g_io_channel_unix_get_fd(io);
-=09if (setsockopt(fd, SOL_BLUETOOTH, BT_PHY, &phys, sizeof(phys)) < 0)
-=09=09DBG("Could not set LE 2M PHY preference: %s", strerror(errno));
-
 =09asha_dev->io =3D io;
=20
 =09asha_send_interval(asha_dev);
--=20
2.56.1


