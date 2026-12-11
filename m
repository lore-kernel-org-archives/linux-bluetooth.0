Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005894;
	b=Va0WHKUBSFY3OzFzkLw6lVQSXEPSClsGGmc7/OZkAjbBwb67rUVwpaWlBqZzNKyuC1D0
	 vXAyTkga5iX8ANcUf0/qtMqR5ZKY84lRdaITWapOF035nTnUkFldEJu9I/IEixshsKna/
	 uX8P2lRXTj9+iDEHghGj9FLh6yUWSb8aIUOosjj0GasctbWXIwx85exmT9XWGVn1dstRD
	 pMYlJcICvP1ziIUWnBfvFZEBraea8tp5eNXNhgUKozyJN75nHaKCdnzNcu+D6aLYkIT0F
	 +w05Jg8/ZdDYp4V+3sthiSzHHsXQYmELzYSmAthOEgtBd8+5SYQH3P0EZF102BXLm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
	b=ldbi/UYOkDtYlKdGP+EnO9ENeHvqbihDlIeSr1IPvvHs1ZU/p9lEgvRpa2ydDilpCtij
	 PIwBQAoqOfQdOoH0hY/ARP3N8oA3q/nR7c3TTv1NzplwxpiR4SCabPXMGZ58ZPmvTjTAI
	 7PZhCDjBUUQ1xtNRKGW00fVgAGyaJ93fFwbePBKhfoC4Ld4qEHeL4Y8871XetyrjNE23J
	 Tuk7MgFBBfruP2iGake0YjrK5YfpLEAO6PhhXBjcGLIL4bgAOpO1cUbYooYt3NoAMuf0M
	 JPMx0mmgVD2XUvmE+U1mc3yAAdlxrMZvjoxhS6gkwYkNNw3wN3LmbAROBNK5WBNWadg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+pJ3ajS;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9E1606A6A0
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9E1606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+pJ3ajS
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso322879241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005893; x=1797610693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
        b=U+pJ3ajSO+R9Sh6beZqlInRBYyKvWo4NkDESREexw7IRU0+RJAurSsWlwWDYFLeoSD
         jL/LEjUsSMBlJSqft/IQyOuFOEFLAhc0uqE6QFiTRKcYuikdGAv4hLpI8sPiFdSw2PrA
         UOOIR9ZPx++LTLji49kbhyMfcMHD3hSirpmKw0mGgRMbb/tJrKRvxVPi4e+TKPEQRox4
         raso8ue16hcQRH7XbXIkRMjAvsbdU2sjvHywgACeoxbj6fsjjsznV3VrpiEP3TXmClYN
         +T+1HmX16RmLU/VW5+tVpcronXiwHWFK35WZ0RZOk3Ig5bofaAhDuKU8Ev0422PZfcv9
         +Kew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005893; x=1797610693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
        b=yTy/wZkwXqMDP4cUpDZQ8Wh0QfTQMmauYHow3o38WjWI7HoXXlWEFO7uJXM3sw/7U5
         LfW9zwuui+UBimnAQ9DemNd39Y52Drvk/Umx4rvNyeAvrR3pE7tNVu1IenM9I4J1xEzy
         s9kIxSkoQH8xmGUt1/gfHkGGc6GkNw7P0+/9WPEwjwqgkIV9C95m7BsaDuh12C0IWtFO
         VIqWOZA6VyvrRHvdoqee4O4GAwM7mdc9YFC65BT5bYKJTKoR0p8rF7CiCmsxCmuIwe+S
         8fmCs0qTs1mBNlz5qv3d0o39/zO0BtxHlvKVnQsdKdAJtOeDpd3KlPE2+f+ZnORqw+jV
         O+jA==
X-Gm-Message-State: AB4q+uECGhKytnH5ph9fKIseYpSxfQhBALw+6wiA1LZ/awsMIKqkRg1I
	PqIbzW/AHpCL9eGxxb/yXMu8DPkDw5HUn08/GgPTL2ROkAHJkpIcRhpdjbAhj9zR
X-Gm-Gg: AZFdTZfA/thZHv+t2qICsoisNJ8vZllHQXhTi21jKysrFq7JrAAsQKl1Wc858r+ggkP
	GHcqDN6PkqfWoD6S8H/dSNtU5sN6D+LyYjLQqTRj4YVIstX2xIyfazrxb3H01Y397QdgJ+kUBfQ
	bTYTVtBjjCZ64wg73perek2D/wftJOalP7DhUziAvpmsYmAwpLlyftULYQHILduZBdz7jDIj8Pu
	zR9JKEUY6sc0ZwBXSsIQ4nU1konA7WYKsEWERQtfhXB8H2Wg7jeSS6QdTsNmzayAgZZWzQCd0ec
	R96UhLyo1Ym96pE8iK7EqWOowa2I/Xo4absmPoet4BRy3ITE6UJc7OkDxd6p39z//3MnHC7valR
	3RzQPcWSH5pazBtpOb3NKB3uBH0/JG5nxHaso+oWJcVC8nF9F/i6tgxXsxPMK6feIr59SK6giZw
	fnd/BNeyfr09jD9dYe+X3pCNvAIiOo1+h3nxdhj7NJRqR8b0GfSDL3VPYG+XJlmsmBD9RfnOGVp
	PTfL+pezX4tUJoOfOJiDIh/F5HUCBGC0Z+wAuSg/WBIaRH+Of5tF1B4jf5O8Zv+q7nGZCSphe79
	DpJxkjgXWUvJdVbc/jHwyq4l4AOVxQZgOA4RN889y6jXI3aWPRoUO85bThgUqsm40q3V/VRhWZo
	h8MeRCFDkCw93xdKDSfZ25AJKYYFyR6hIcxmeiK2/dOhW5QqdmLwnmIZG
X-Received: by 2002:a05:6102:149e:b0:7c3:9464:efaa with SMTP id ada2fe7eead31-7db72ef0ad2mr2819854137.2.1797005893304;
        Fri, 11 Dec 2026 08:18:13 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.12
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 26/39] doc/functional-bap: Document voice, mouse and power cycle test cases
Date: Fri, 11 Dec 2026 11:17:30 -0500
Message-ID: <20261211161743.4125097-27-luiz.dentz@gmail.com>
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

Describe test_bap_unicast_hog running with a voice stream and a mouse
as well, and a unicast stream re-established after the initiator power
cycles its adapter.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 62 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 52 insertions(+), 10 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index b355a12d38a0..9d522bc7bc56 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -238,32 +238,74 @@ while it also scans for and pairs with a HoG keyboard, as in
 host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
 the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
 
-test_bap_unicast_hog
---------------------
+test_bap_unicast_hog[keyboard|mouse-music|voice]
+-------------------------------------------------
 
-:Setup: As above.
+:Setup: As above, with either stream:
+
+	``music``
+		``client/scripts/bap-source-lc3.bt`` on the initiator and
+		``bap-sink-lc3.bt`` on the acceptor: stereo music on two CIS.
+
+	``voice``
+		``client/scripts/bap-duplex-lc3.bt`` on both: a voice call on
+		a single bidirectional CIS, see `DUPLEX UNICAST`_.
+
+	and either HID device on host2: ``client/scripts/hog-device.bt``,
+	a keyboard, or ``hog-mouse.bt``, a mouse, see **functional-hog(7)**.
 
 :Steps:
-	1. Pair the initiator with the acceptor, and acquire both
-	   transports, as in test_bap_unicast_transport_acquire.
-	2. host2: start `bluetoothctl` with ``client/scripts/hog-device.bt``.
+	1. Pair the initiator with the acceptor, and acquire all the
+	   transports of the initiator.
+	2. host2: start `bluetoothctl` with the HID device script.
 	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
 	   while streaming.
 	4. Initiator: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
-	5. host2: notify the keyboard reports of test_hog[no-sci].
-	6. Initiator: ``transport.show <transport>`` for both transports.
+	5. host2: notify the reports of the keyboard, or of the mouse, see
+	   **functional-hog(7)**.
+	6. Initiator: ``transport.show <transport>`` for each transport.
 
 :Expected:
-	1. Both transports move to ``State: active``.
+	1. ``Acquire successful`` once per CIS, and all the transports move
+	   to ``State: active``.
 	2. ``Application registered`` on host2.
 	3. ``Pairing successful`` and ``ServicesResolved: yes``.
 	4. ``Notify started``.
 	5. Each report is notified to the initiator, in order.
-	6. Both transports are still ``State: active``.
+	6. All the transports are still ``State: active``.
 
 :Notes: Checks scanning, connecting a second device and HID traffic
 	run alongside an established CIS stream without disturbing it.
 
+test_bap_unicast_power_cycle
+----------------------------
+
+:Setup: As in `UNICAST`_, with the transports already created.
+
+:Steps:
+	1. Initiator: ``transport.acquire`` for both transports.
+	2. Initiator: ``power off``.
+	3. Initiator: ``power on``.
+	4. Initiator: ``transport.acquire`` for both transports again.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. ``Controller <initiator bdaddr> Powered: no``, the transports are
+	   removed, and ``Device <initiator bdaddr> Connected: no`` on the
+	   acceptor.
+	3. ``Powered: yes``, then the initiator connects to the acceptor on
+	   its own, as it is bonded and still advertising, and the
+	   transports are created again.
+	4. Both transports move to ``State: active``.
+
+:Notes: The acceptor, which is also connecting to the initiator it is
+	bonded with, does not act as client once reconnected, as the
+	connection is initiated by the initiator.
+
+	Turning the adapter off is done with ``power off``, i.e.
+	through the mgmt interface rather than **rfkill(8)**, as the
+	emulated controllers cannot be blocked.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

