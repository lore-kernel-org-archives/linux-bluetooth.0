Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937130;
	b=N4pzAE7vuxznaSVFLNz0NtHbk3Rlj63wrYENqLjRRylg8F6rvfAgmjMBkH35kIs8z0Or
	 JQaDuyqBJA+V6msKSbg/zr/J5j+YDhpQc5dQ+sTWmJUR50iFBEzVggNh7zL1Tax5U4dvv
	 dWc07EfiUlSacpRkuJB6lcdgcUK1ksOlAXt0lVBvWTNAvlHgkbp2g5XMoO5JkTqzdh7EO
	 tX4PYgOiZvAVEhbsWGRuvC4PMezIkb6wZ5gI7SvNPuIDeGoopWv/34Vh/KwkWS9p0nxZY
	 lHnYE37+TJn7lbVyj8uGtvGzIqzQ9uB1tSIlpgVrxaxiCASiN5W6wN+sAuDBBmlZJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
	b=4yu/biQBCzi3vR4uL5mUYlZE+5Rc8gazzICBQM/0DQyaKgKpuBCl08hRDoNx+Okgrqlz
	 oscpvnORP8JJ6D8XmXdjW0QT6AFhg0thB6zA8PIzTJD7H+G+Z0rL03rA6pfTRDH6apXqa
	 1+YPb38CHOvCzQmrglEcYlJR+z8rdYQXwaNxXVfdyzEwKttErJy3386U7bzvIpm3OliGG
	 /9GB8FERLwm4v0Kzzvf+goTA4HKvjIxUBUogXidCjWR7uzRR0P/F+zTFs184XRy+/3bOS
	 jZJ5ntzZcRDtPnVRXdH40bFw6mGfQVaWuQn1yY7YIATd8ZTvJNY6ZoIUoNBt6RInrcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPqMX4ge;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83833606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83833606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPqMX4ge
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f037541aefso90530e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937129; x=1797541929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
        b=cPqMX4geOzyi0m2uQyO7TJ50gDMo4jd2Ct47tmFJSav9WBUy59GY7eoOByGwxHyPB8
         meqYArdN+NzolXTRbgyl7u1z+lAH8WyFqWhZ6OkCEoPPQA9+pAQYe+sUKEl877mEvIqR
         NOybCcG0ogH/h9fKsOYl6XWdGilq6GvnuqMWVyK8JPnYP6/nen+SKmTK3ONqafmAtmol
         rBEwKrBQCBXi56IHfnK4jcnNJj4GTgi7FhhxNt+hqS4dADcaXEElLgAcyWkeoe0RwE1+
         6wPp1PGn8StpVtRvo+Lq1L3l3znc8OiUj7totVj7Lysrdagd4T+ycOSjdID/0Vw+/33V
         XURw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937129; x=1797541929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
        b=03o1IJ/pkTd1X6/UdzD4sQkl02j/24kZ02ebDnME0b/aQIruiwLH05x+vGGwbmUr7b
         MvIrjm1LyHOGcz4fWNDbEs9C5k7+YmuOxf9qJ785zhKCCQ4853iRHs00/67cJ1NeI6sA
         Bbljs/myEqW0vDfVtbZxnlcsifG0KrKC9Q58Ru70Y3qwL7JEZ+O1W8v6DOyCmLpJ5KIv
         Mj5UirZhDAzfuLl8aU0ygsWjjlIyeF1mYxUtNqIPIVxZG5ep46wqic138WZHEe7uorxL
         Njz61tGTD7B/4hVA0OiyEZ0TbKFZQiASh+fuu6x132pf5OqN7y5G02WF/+t2cpK/E93S
         lwhA==
X-Gm-Message-State: AB4q+uFKZ8egqN6QUE5g36Mk/rq27yqgLXNSi5aHMZhC2SFyLhsrI5la
	A4up91KV+1pi/yHA9Yn292prgEg2Qrlz4tcdvSEeV0B0Kw7ezHn57IinY25zlXzM
X-Gm-Gg: AZFdTZfmREg0fsP6rAY2DS024KhoGJacAcb7vXUvgm5G8Zckb3jHWj4tQG6b3gHXYK2
	phDechpYdomwotcXJUl7VCQypVEWcfgGX3jmwIB6Nd60BdwCj56YWY7cRfcp9GVFoeBpmVcEfF4
	ZBPSO2wUVOvec9b483D/t3yqE9jbzAMst42uSAhFgs+vklDLX5T+cYMopymhRtpK2vSv8dHp0XP
	OGetf1u+30KP1i8s/x5Oiyw1eVFBrrDcrWAPteH3SiA5uz1higetGGrKcynQi89DVV8C+roJanw
	3zsC8bLtQUNZR+iNJ2GNy+9uXlCQE7pNTXxWXjwAbI1EtCNyalEoqJj6byUBcMkUqt1Iw/859j/
	L9rz04YTkBLWy/wEKUX50uwbnC/J3aBLCcSXwIYZkER/tFCFnNfOWdOgPThoywJy0b61akn4SMT
	dXJXxcbsgj8Wh0EJgMLw13lof1rvgfR4qXXux7lCtg9OcBw644IvGTPn7aKox9JlxeWtWVlLI/F
	hNXTdTyF9ppc4kesM9Ud7Zr6AM7usjgSRyMfBcyK9HG0qoaW6/xElEza5Y/neQsCUNYBdYDq2Fe
	kAsP9mr3ctShpk+FAi9sDGlUgbBBLFUZF/zNc81Bqu92p4tUVn2vSXDAH4LN6iTX2GQE1tzkZ4y
	EEGORF6gI5OXgO1avKmMXJZS9Htz3D39hLv3/7mTdook71weLaHkCylM0a9JeLpifwWuk8iXQDs
	kZ
X-Received: by 2002:a05:6122:3c4d:b0:5ea:b1f5:a657 with SMTP id 71dfb90a1353d-5f0675a9361mr694536e0c.7.1796937129463;
        Thu, 10 Dec 2026 13:12:09 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.08
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers
Date: Thu, 10 Dec 2026 16:11:22 -0500
Message-ID: <20261210211148.3821870-15-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

The BIGInfo was only reported along with the periodic advertising report
sent once a receiver synchronized, so a receiver synchronizing to the
periodic advertising of a broadcaster before it created its BIG, e.g.
once the broadcaster restarted, never learned about the BIG.

Report the periodic advertising, with the BIGInfo, to the receivers
already synchronized once a BIG is created.

Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index ad9f68e21daa..fdcbc1a0cab4 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -7664,6 +7664,26 @@ static struct le_big *le_big_new(struct btdev *btdev, uint8_t handle)
 	return big;
 }
 
+/* Receivers already synchronized to the periodic advertising get the
+ * BIGInfo of a new BIG with the next periodic advertising report.
+ */
+static void send_big_info(struct btdev *dev)
+{
+	int i;
+
+	for (i = 0; i < MAX_BTDEV_ENTRIES; i++) {
+		struct btdev *remote = btdev_list[i];
+		struct le_per_adv *pa;
+
+		if (!remote || remote == dev)
+			continue;
+
+		pa = queue_find(remote->le_per_adv, match_remote, dev);
+		if (pa)
+			send_pa(remote, dev, 0, pa->sync_handle);
+	}
+}
+
 static int cmd_create_big_complete(struct btdev *dev, const void *data,
 							uint8_t len)
 {
@@ -7728,8 +7748,13 @@ done:
 
 	free(pdu);
 
+	if (!evt.status)
+		send_big_info(dev);
+
 	return 0;
 }
+
+
 static int cmd_create_big_test(struct btdev *dev, const void *data, uint8_t len)
 {
 	/* TODO */
@@ -8782,6 +8807,9 @@ done:
 
 	free(pdu);
 
+	if (!evt.status)
+		send_big_info(dev);
+
 	return 0;
 }
 
-- 
2.56.1

