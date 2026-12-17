Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510649;
	b=yQGU9FrrFQqtFs0SmQSo3PE41dEPXHjK6/Xwzvn7taMjNqhVQtI+pvBgk9aUX0fbCMII
	 Gg/zjFWHtZzKoibKhKr1vairUTR7GQB66vN4BJ1+lIJ+J3ef8FzZ2OuezIEj/diIWQSwn
	 37iDu0KeRwBibYR8EUpNbvZBK2fF7eQDkHgS7hkc2H/CAKdehO+5MzY8GW9uVWcP3Lo59
	 C4tFa6z1pfMFQapt3QlcNP+OYIOLaVzTegcpn4rV5VPJXT7TFfs8U5AFlfF6f/e5hwzG7
	 NbEgAZ8Jirj27xV0I4AMRyTCbguSECwKMXoPmD98Lv55IygsbT4It2b2JwhS9aUxGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NRCxFvBXyqRw7SH/SJ9Qf0lrd6R+YOurkUaiDs8ygxc=;
	b=MbsX/qRj6vRmkFUWCkAup0FdqGCqZJTSb5Cr1J9mqFj+cBFnL/1mo6nTDAck89EgjFWm
	 /1hcj0/K4KTMGH5ms9u5BL2HNf1Qne0JRagYyffvOfYxSt7/N+lxXUhv1tRaQoRM+DA+U
	 LZkYPInEeHtixNTAXWoiRAXHErOjsmjbb1h4M6Ls/qGAuELNp5G5/7aKIjHxE1DnfLSJ1
	 L5zTbRkfwICj2boMXlTGRWzadzfEQxe6Mtqwjrb5DaNuJzWqrSJoIvMb9NwljR62RzDCv
	 m3WqnjiA0SU4yCFKtQtxcb2tfYvxYITWSLyhkZVEaPauaj9utSvbO7+bfKTRx8ZcYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT+OUUey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71A2606A32C;
	Thu, 17 Dec 2026 12:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT+OUUey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25F11F01564;
	Thu, 17 Dec 2026 12:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510649;
	bh=NRCxFvBXyqRw7SH/SJ9Qf0lrd6R+YOurkUaiDs8ygxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YT+OUUeyPFv+CoupVC7GVl673efJFXwxKI0TxwZzKLHHDzOmBA44FtTlwRaQ8IwVd
	 sw/82POglpdf+NxPRZtVI+rVrqx4OqC1oljDTA6SHajmPnaefb+RP4TzQqoGWhfSw4
	 XSKBvGUIR+6MJ4O45sB2vmXzPmOz4c+nS5fr27XEX2HJogBcljNQraXSSlBWCZjgE/
	 tCUF47PEj8SoA5DRVHCWoer2KY1yio223wF0lmeSj0jE986lDAW762JykhLJqFsF7l
	 pNSxx9hFIugiZZdlwlWtUnpzj8A/9rqWs5YBX33oaORBEAdTu8r6pZtbqh8WLaakhL
	 /8OVrRMkMQhBg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Masatake YAMATO <yamato@redhat.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 6/9] Bluetooth: Cache parent socket inode for bt_seq_show()
Date: Thu, 17 Dec 2026 12:27:40 +0000
Message-ID: <20261217122930.2573814-7-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217122930.2573814-1-lee@kernel.org>
References: <20261217122930.2573814-1-lee@kernel.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

