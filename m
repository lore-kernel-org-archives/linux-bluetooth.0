Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042446;
	b=rNmNzPNdtTtOTS2nV+3vbTME2TOzwKYNON/R7G0HhUzU3wMQxJ1uLMrIkgZVVwsEHJP6
	 NYZxB0aur+y7JfbXDMvXebTUQXT135U7j022DWLkYnvtlwYhwO6WtJt5Ker8Lt7fsYJDu
	 wBIo1kak5WiCs8ol3cRMNeeXD4fe0Uep5m/OKyvQbGcFAx6E0t49JHik033Gl/cX9h650
	 F8mj0o8S8Oe2Ny6ZKWNE1C02wMEZZZmUCxK0tnHq108or4iYFg/LKia/iJwXthwacD8FW
	 l0Z3CO5z7OLlqnGOWMCq6k65+t7QPKUxU3xeCyktB8EthGynXduhMkEW/AB/fYO9eqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u0/o5w2PJzOojTPAuqvtsuiADdRwB3K05HWOn9OPj3w=;
	b=ob6xYsKY/7MhtwWQBj/11qPt+Qb2R56ggLsPqhGfuSKRsCWSaSNIJOgWANulQu5cBqqQ
	 pIajD3rO4c43FJZCSPpXi0TLn2n5v4zeuEp+4DIig4EQpwJsBG/hEGGMgnclSo4TtGcaT
	 ftTIIJ43QxfucCA2eUII2F99X1G3kmlwRxTucnEOODeMSbFucvVQZNFpphWkAihzI9atQ
	 3O7g0Hr3u0284DoiTehmkNP/iu8GS4zq+BwggVi+HOjcTma7iylruWwj8yYvwGTtDzD3F
	 olJpMYyZs7RMMmX53ppKmtOgvJpGIvp470zI31rJfpi9/heFkmiW3Jd9maKpy0EIMMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHeE8Smr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE840606A31A;
	Wed, 23 Dec 2026 16:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHeE8Smr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292331F000D9;
	Wed, 23 Dec 2026 16:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042445;
	bh=u0/o5w2PJzOojTPAuqvtsuiADdRwB3K05HWOn9OPj3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QHeE8Smr1kioc44Mod7x4gmo8qz/BY3xQNXTObLKPUTng+Hiv0FjktqP3NOD0l66m
	 R3KqskpKOjKeGc6xLoxwHkr664Epe7EF6ZICk6Aed5R9/QU3H9MDIVUhac3K9RLcVm
	 JffCLvkjRwxrIsCEiYfJlJ5g6iG8f6n5kqPpOH9IBjINbvwh0ge+jXX2tR5PdQE/CP
	 vjgIutlYClS0osfc931lACYSY2gAxGqoBozsVxK1UUZkUgwIm+Cn/5Cd+e3yUc+c/5
	 SgfZn68Z/zAmlIKBOERsyZ6eQyHQ4K1F3sIblzpudciTEU7MIFfQ6Ra12RE3Faia2H
	 K4cudlabONoYw==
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
Subject: [PATCH v3 4/9] Bluetooth: Cache parent socket inode for bt_seq_show()
Date: Wed, 23 Dec 2026 16:10:27 +0000
Message-ID: <20261223161304.2290575-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223161304.2290575-1-lee@kernel.org>
References: <20261223161304.2290575-1-lee@kernel.org>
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

v2 => v3:
 - Reorder ahead of the reworked patches per Luiz Augusto von Dentz
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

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
2.98.0.rc2.307.g244b56dba8-goog

