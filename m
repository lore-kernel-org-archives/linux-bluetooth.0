Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005877;
	b=a2GK9pTKZfhXGzBFryVBp7JfjfeAbZk543FvnAKhhimByJ+gAuorULUarysilLBWq1FN
	 sqNXS5R29ikUy4Hdx5OQ3oLrSeqOWKLI5GuCDTre3EyuzEJL73u786me/HzEmfxoZYKZ6
	 BR9xoZEqyk5QHm3zA72Z796EjW+gcMyVdBX+I3UNO45s7bP4WmAqwY0gP6UbTjiefs0Dt
	 63cgFEbdu1l9CgUj1eoSKcLAtByeuq2cUKI/ybmkV2eklhKkm7QVASUqnQiCg+NlFx2sC
	 CY+nam0ZVF7rQTBhkwnYfe0pEQuruXe52VEej+KqSJlXAZDaYrKi/Va7JbT0CpE8Nbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
	b=CjbUaAHnqKtCkKsy8GNucCBgmekUxfi7cnyxJds4y6oS1FqLdQwkWGcOnrt6GpThiWQu
	 3QKnYYEI8VrXxHloal67U9cd2DxtU0YZmVrORLIQrDgADtT03tJR8QxGqygZL5QH99oxn
	 0+eJeUKP2cTHcNCaA+xGJESB2Ze2K8PDmFGBUzcf7nfZuMg/xHq2fRKwdS2jrKTslvJ0M
	 2jh6COhA3qjUVS/J2B+tsS23jr164a84vZPLWQ3zqEAfhn9o7McBJOIdbUeXMHwKWZcn0
	 85Wzq6hz6EEmhinu/w2rXtdV+i9THCGKquFBvgC6Rjx9zT+Zo5PFgsAE8Cj5EM6opaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VelyJZ+I;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07E7606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VelyJZ+I
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so460911241.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005875; x=1797610675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=VelyJZ+IQjdjD/yR+whK1mm4OrsHiv+UwwVR/mcVFMITRtr+Q5+L0I+gZmVedcCz9F
         GDOtLzpk+TB1UCoNl8EyjulRcvxwjnXO3vj0i16hGCUtE0Z1E8qOJkC+o5yUxWTSE7WW
         LxOp45iRPQpu3g0Y2YcHB/9xfM9q9D0T6pK9ZmNijNxjzZGEjRkQ3apTmz4nvSO4PYcF
         wMxDQcobAn7Rde1kOetlIG4QQpkFGoAr710RkWlVI6ILDoTOJKHdpxoWbDRWRI7Eadag
         8tFGGG20thS+Ps8Qp1D8r2WJEZsFrI9Lew3mDCozkdHbXxSA7asYYXjX/ADkaKGCejBz
         M0tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005875; x=1797610675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=wGvI0XrnreM/LuXwGNVNttan+WXSczllNzLWam/Xm/z1KCza41/NOHWqw0d9Er9rmD
         DawW+NW0tuAOdYXy3ElaHO+akI9VS0U/AggfI3gCiP0R6kY2LABX9QFan29oouXW3bhM
         mTAkH8b1Qe82QoW0YTgGol31ko1rv45QMcT9ZbGapOEo9eiyJRo/fTNYIJnR4Q1cjhUl
         A973+13mQno+FH7Z3PyOXUWKkznx0zpuYx2FH81vspRUchgCaNo4K34djGj4qahBF9CL
         l5nRAjX2TkQTv9KVNQ5Cuy2VO0JEIvI7/VWVvjU1c4Spo6AMEHu0BwbCP85RlGY9klSN
         2zVA==
X-Gm-Message-State: AB4q+uFlrY6H8kIMZc53lOg3OgVH5mQtwbuvh43qV/E6dV9TQILSrplz
	83xWqvuQ2rcQryLGyf0yjxfF1ppN3I9smFIdTnQ4fnBSmBA8uBrVmk7LS4lryHx5
X-Gm-Gg: AZFdTZcggpFMxWRwK5NAjqTlFgwA83/ZyG6+PGwq+BXMrFS09w2BY/XcigURd8xOO4w
	Kknsm8bz7WNyd0go6cdv+HUy0gA4duFde0sdpitLpiDkhTrMB3/yPauvfOIxJKJ4dALuOdujz2Q
	7RM/SqVZhkSLnzEF3pd6BkDCJXGSjkL+cXQ+FwSaovczNQuwIu3RtkltzX+bDnJFlOKKF52BA3a
	IelW8rSX0Ef8snhKG7Wj/iE36ZugzTB6uGIYOw3+Y1QgDMlNsaPIqFrOeAPxPnEo4H7QM2XDRl+
	OAmm+0BnEA41Uw5NW/okt+jOD3dcBKIPDrj7fepsB3tmOKLCurdgdLiryNGZX+uQS++LWv+s1Fq
	L8hrLeQKv+l7k/EQEHRXqb6SjGygzxvGmqDzKCu5Awil65fKAblmSInlFlNjv5ci9jvcA/06Y6F
	PY7jz5JPhrtrXammaY1NOUhMaIXXpiNIxCtZloZFQeLHAa0vBxSbqL7cpGDXVYOYrNaj9+fj2Nm
	L8sLqdaN3AdSyRl/8ZWhc/6l5f0FxZa3YDPkYt6YyNpQeVriNSxJXRf9lXtNzAA69iu4F+PNCku
	0vGBFRGbCE+Z5ZjNn4IM9jb86QFnu2LA+npfVXMR7acCCfNcC0udNAe8GcBlqswVDt0K5iNXq82
	0N7J4alTuYW9mRf8cabSZUyw6aUGzkgO+sU1TZKPSMrI1EJwXoG3ebgdD0ZR1RGDThhUnkrtZl3
	Qw
X-Received: by 2002:a05:6102:50a9:b0:7db:2152:c821 with SMTP id ada2fe7eead31-7db73140511mr2798654137.6.1797005875494;
        Fri, 11 Dec 2026 08:17:55 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.54
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:55 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 03/39] doc/functional-obex: Document Object Push test cases
Date: Fri, 11 Dec 2026 11:17:07 -0500
Message-ID: <20261211161743.4125097-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

Describe sending and receiving a file with OPP, so both the client and
the server side are covered on each host.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-obex.rst | 68 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/doc/functional-obex.rst b/doc/functional-obex.rst
index 6cca30978b42..349c84cdcc72 100644
--- a/doc/functional-obex.rst
+++ b/doc/functional-obex.rst
@@ -88,3 +88,71 @@ test_obexctl_list
 :Expected:
 	1. ``Connection successful``.
 	2. ``ls`` prints ``Type: file``, ``Name: test`` and ``Size: 4``.
+
+OBJECT PUSH
+===========
+
+Two hosts paired over BR/EDR, both running `obexd`, one sending a file
+to the other with the Object Push Profile (OPP):
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |     BR/EDR      | host1                  |
+	| OPP client             | --------------> | OPP server             |
+	| bluetoothd, obexd      |                 | bluetoothd,            |
+	| bluetoothctl -a auto   |                 | obexd --auto-accept    |
+	| obexctl                |    OBEX OPP     | bluetoothctl -a auto   |
+	|                        | ==============> | files in /run/obex     |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> files are transferred towards
+
+The hosts are paired with `bluetoothctl`, as in test_gap_pair_remove,
+see **functional-gap(7)**, whose ``auto`` agent also authorizes the OPP
+service on the server. The server runs `obexd` with ``--auto-accept``,
+so the objects pushed to it are stored in ``/run/obex`` without an OBEX
+agent.
+
+The client is driven through **obexctl(1)**, which can be reproduced
+manually with:
+
+.. code-block::
+
+	host1$ obexd --auto-accept --root=/run/obex
+	host0$ obexctl
+	[obex]# connect <host1 bdaddr> 00001105-0000-1000-8000-00805f9b34fb
+	[obex]# send <file>
+
+test_obexctl_opp_send
+---------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Write a file of 1 MiB of random data on host0.
+	2. host0: ``connect <host1 bdaddr>
+	   00001105-0000-1000-8000-00805f9b34fb``.
+	3. host0: ``send <file>``.
+
+:Expected:
+	1. ``Connection successful``.
+	2. ``Attempting to send <file>``, then
+	   ``Transfer <path> Status: complete``.
+	3. The file stored in ``/run/obex`` on host1 has the same length
+	   and SHA-256 digest as the one sent.
+
+test_obexctl_opp_receive
+------------------------
+
+:Setup: As above, with the roles swapped: host1 is the OPP client,
+	running obexctl, and host0 the server, running `obexd` with
+	``--auto-accept``.
+
+:Steps: As for test_obexctl_opp_send, from host1 to host0.
+
+:Expected: As for test_obexctl_opp_send, with the file stored on host0.
+
+:Notes: Covers the same transfer in the opposite direction, so that both
+	the client and the server side of OPP are exercised on the host
+	initiating the pairing and on the one accepting it.
-- 
2.56.1

