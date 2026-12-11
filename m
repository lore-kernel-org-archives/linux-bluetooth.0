Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000999;
	b=NEsXD9NShAyEXbWUyHbNV5QSdssaTqs3uzlAsokvDl4BRYkrx41xC79z7OttjBs8xBkg
	 pxNfQCo2nW6TmmAKwnUlU8Hf34HAMQHNa1l21I0mQUOa6abiQp9EaPOxL8ZClsg/gbbvC
	 t6yKLwZVALtWsH/skGxY50qSSGCdQzw7MPYCMPNW4SDT5X1xOa5xu07ON3eVigvURqNEz
	 eXsYBbeO6GFqMaQ35U/QowDcZnxNq1Aub/7WuUMU18yEDWzeI5kVXm/1uG0jUuXSrQufm
	 fvdV++4vyiP0VuLvHkDk4cdnd5XPBl7hd26qS9V0hfrG9azuZoDOTIfSeUngkkhxbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yeE0M5vPsaXc9/Ui00NlXIUpN7l0zJSlVpPdaWj2ZkY=;
	b=0/daG+GobgEiFZXkxcwr/9EwGRueXrNFfxArM8j5NjaOr4rG/1qVVbzw/ItY2ptFQUnb
	 pqrtvwLPfDcm2SMAHGU8CnpO+3A2g7uOJAOFA9+JyD6+BOhwy3eRGNrioye40ibWpK6J4
	 bQ9nh3uv9jW58gGnxSoGHJ0Rg4Rq6DgbbcPmXoo16RgmLZt8+CNyuW3eTeHGQKSWJekkh
	 UlPgmmqm7cx4JBzKp3YwgnTGTG+jxj8cu5GiB+fxTkga3YRiKPs2c3YyXhRVXuV14H7Ve
	 t1C/7U7osKGD7/lC6tNzdGuXEouK/rZDsjPdELqIvgP8/NUu1tQ47Ou/ZAXAVUTY1dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHeHEGd4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE25606A31D;
	Fri, 11 Dec 2026 14:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHeHEGd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 154441F01562;
	Fri, 11 Dec 2026 14:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000999;
	bh=yeE0M5vPsaXc9/Ui00NlXIUpN7l0zJSlVpPdaWj2ZkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aHeHEGd4eGR2ZKA6frRzN8N2KBrwun0J3hkO+uCpGb7d+XDdsupDZKpmGThquLF1f
	 W6BpJcDWgk0KfoVArCZ3rXX8/vXMkPX1Xe0E9CajybIvrc+9FI5EeJX8T2gyMfVqMi
	 aGPeSlqMVhnQwQFJ+j2Gf0XHjD35RumGDZPO+cOne8+E/uyp1pflXn3vSBX6UHTHdY
	 OQ446J85NvNhBIP8M4XazOa8Nk9XmsZd++ESyfKqHMTICLAPcrMtW1Oz5RwLfs6yOB
	 zXPVJJqx3Xrp0BISajw7JPaWQAbYZE/YUGWOxStCYh7g/xd2yzo4Ptl1HJzZZ4g56y
	 0isHM3vbdwF0g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>,
	Masatake YAMATO <yamato@redhat.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/9] Bluetooth: Cache parent socket inode for bt_seq_show()
Date: Fri, 11 Dec 2026 14:54:06 +0000
Message-ID: <20261211145535.4008466-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211145535.4008466-1-lee@kernel.org>
References: <20261211145535.4008466-1-lee@kernel.org>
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

bt_seq_show() reads bt->parent and calls sock_i_ino(bt->parent) under
read_lock(&l->lock) without any synchronisation against
bt_accept_unlink(), which clears bt->parent and allows the listening
parent socket to be freed.  Taking a reference on bt->parent inside
bt_seq_show() is also unsafe because dropping the final reference under
read_lock(&l->lock) can invoke sleeping socket destructors in atomic
context.

Cache the parent socket's 64-bit inode number in struct bt_sock
(parent_ino) using WRITE_ONCE() in bt_accept_enqueue() and
bt_accept_unlink(), and read it with READ_ONCE() in bt_seq_show() so
the procfs iterator never dereferences bt->parent.

Fixes: 256a06c8a85d ("Bluetooth: /proc/net/ entries for bluetooth protocols")
Closes: https://sashiko.dev/#/bug/linux-404d8e27-42e4-4f2b-a25b-b97d69a6c66b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 include/net/bluetooth/bluetooth.h | 1 +
 net/bluetooth/af_bluetooth.c      | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/bluetooth.h
index 777bc1a0336b..5d6947fa6e3b 100644
--- a/include/net/bluetooth/bluetooth.h
+++ b/include/net/bluetooth/bluetooth.h
@@ -499,6 +499,7 @@ struct bt_sock {
 	struct list_head accept_q;
 	spinlock_t accept_q_lock; /* protects accept_q */
 	struct sock *parent;
+	u64 parent_ino;
 	unsigned long flags;
 	void (*skb_msg_name)(struct sk_buff *, void *, int *);
 	void (*skb_put_cmsg)(struct sk_buff *, struct msghdr *, struct sock *);
diff --git a/net/bluetooth/af_bluetooth.c b/net/bluetooth/af_bluetooth.c
index 103d61d13fbf..5b8cf1463360 100644
--- a/net/bluetooth/af_bluetooth.c
+++ b/net/bluetooth/af_bluetooth.c
@@ -225,6 +225,7 @@ void bt_accept_enqueue(struct sock *parent, struct sock *sk, bool bh)
 		lock_sock_nested(sk, SINGLE_DEPTH_NESTING);
 
 	bt_sk(sk)->parent = parent;
+	WRITE_ONCE(bt_sk(sk)->parent_ino, sock_i_ino(parent));
 
 	spin_lock_bh(&par->accept_q_lock);
 	list_add_tail(&bt_sk(sk)->accept_q, &par->accept_q);
@@ -264,6 +265,7 @@ void bt_accept_unlink(struct sock *sk)
 	list_del_init(&bt_sk(sk)->accept_q);
 	sk_acceptq_removed(parent);
 	spin_unlock_bh(&bt_sk(parent)->accept_q_lock);
+	WRITE_ONCE(bt_sk(sk)->parent_ino, 0);
 	bt_sk(sk)->parent = NULL;
 	sock_put(sk);
 }
@@ -870,7 +872,7 @@ static int bt_seq_show(struct seq_file *seq, void *v)
 			   sk_wmem_alloc_get(sk),
 			   from_kuid(seq_user_ns(seq), sk_uid(sk)),
 			   sock_i_ino(sk),
-			   bt->parent ? sock_i_ino(bt->parent) : 0ULL);
+			   READ_ONCE(bt->parent_ino));
 
 		if (l->custom_seq_show) {
 			seq_putc(seq, ' ');
-- 
2.56.1.987.g2ec0ab4260-goog

