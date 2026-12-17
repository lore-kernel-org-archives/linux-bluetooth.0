Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510575;
	b=EHwKCSiErmPuPi4rbxSF7YrJ713nfXutdSK/ZSwq7mDq90McGARFT/aU5G4OaEzqBFQm
	 URfeWATU4eEkBjEP97Jsv0Op7szDRm2tqscOz6MsJVyR9AXgd+EDB2g2YEXnmM0yx51sU
	 vyXSZxOvtN5wYFYP17q9lMHj6Fk3yD/XMF5/1eBBr1z3Ih7Q8/sZ++hAPsyD7XG6NJ9Ji
	 pjvwJnLGMRe2vsuGwRJJd28sj7awnmbuuA3r3cDN0GUhJ1f7QuBKQNa1CSBM7A4f6BvF3
	 GVASZ+PSvLZZOATRQvZ4B4l2CfBjl86oUS116REa02r96hhaXIlB3r6I7CGv4BSkGWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U2RUBbV4NqlLMc2+HA0sCru1o+Bbu3u6DLN5HPhbO/s=;
	b=M2EpVhS/tT7+nj1y/hNL3NXD3YdxqaDCVmaTwb2rpo5U6PTRfeMZPXHkiDR6+jhX48Tc
	 /A7hG5Hiie7ojjES2aNgWnW4BTCAa8qvRh770qK8atn7/yCVFFMgarnT+ThlaUOzCj/dJ
	 jZmiujVivBytrbjIhGH4KM2UY5pjvfDW9Plyz+7c6MkWlUBbXJqWG9oxCQjjeiNttSR6i
	 iTbzGaaJeH/I4YjqzWpQXv5N8VNQAJYfCPEFRAExHADTlRBMYkEQJ9ynxIYJE7ecdHgib
	 adLNZa4i1RbUoGYgZUjMd4NH3Nfw8HgUjCoPx3RRdDQegynW7gNciU0b5yhFtzSTI0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7wgNZY0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99243606A31D;
	Thu, 17 Dec 2026 12:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7wgNZY0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B6D1F00936;
	Thu, 17 Dec 2026 12:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510575;
	bh=U2RUBbV4NqlLMc2+HA0sCru1o+Bbu3u6DLN5HPhbO/s=;
	h=From:To:Cc:Subject:Date;
	b=O7wgNZY0Jbn/a3+6+aTWPERfBliNQSVlTtDgk/0MRU2VatnID2Gkn4VPw6LLS7RRw
	 7TpnP45DLWQ8xOCkMo+1I01GxXcrGItHkn3bBiQ/Cp6b7zjxEuGLJxRW+SThlQcF0e
	 mZkEHNaZ0K9L1rTG4EIzWYMUCjjcn1tQ9x55Byq++9zI8K/9oMsVBP3BPnQ7v1nZ3v
	 EBq0otmWynPyLajJeF+UwO9/m9oWlPVOfuD8DvKy1M4ypDVvA8HyO5HW8fd6Tao7E4
	 e2olpknlpcEz78Nn3sv//psQkkFis0UnwRkbZy21EWBxyqR1QILYEpefIrsyKDyU9J
	 4ng/Nw8pDUrFg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>,
	Jakub Pawlowski <jpawlowski@google.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Masatake YAMATO <yamato@redhat.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Subject: [PATCH v2 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
Date: Thu, 17 Dec 2026 12:27:34 +0000
Message-ID: <20261217122930.2573814-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This v2 series addresses the review findings on the second Bluetooth
batch, rebased onto latest linux-next.

v1 => v2:
 - Rebase onto latest linux-next
 - hci_conn (patch 4): release params->conn before overwriting it in
   hci_conn_params_set() so a replaced scanning connection reference is
   not leaked
 - hci_debugfs (patch 5): hold hdev->lock around the HCI_UNREGISTER
   check and HCI_QUIRK_NON_PERSISTENT_DIAG handling in
   vendor_diag_write()
 - hci_sync (patch 7): keep routing BIS/PA links through
   hci_disconnect_sync(), fall back to local cleanup for non-BIS/PA
   connections with an unset handle, and disconnect connections that
   acquired a handle while cancelling or rejecting
 - SMP IRK list (patch 8): update existing IRK entries in place under
   irks_lock (mirroring link_keys_lock in commit e428ab70fb33) so
   readers holding hdev->lock across sleeping points cannot observe a
   freed entry, make hci_add_irk() void, and call hci_remove_irk()
   after releasing l2cap_chan_lock
 - SMP LTK list (patch 9): make hci_add_ltk() void, copy immutable LTK
   fields under ltks_lock, remove the newly added LTK on OOM in
   smp_notify_ltk(), unlink active SMP LTKs and run hci_remove_ltk()
   after l2cap_chan_unlock(), return key encryption size by value from
   hci_conn_key_enc_size() under rcu_read_lock(), drop stale
   identity-address duplicates, use kfree_sensitive(), and document the
   locking rules

Cc: "Gustavo F. Padovan" <gustavo@padovan.org>
Cc: Andrei Emeltchenko <andrei.emeltchenko@intel.com>
Cc: Gustavo Padovan <gustavo.padovan@collabora.co.uk>
Cc: Jakub Pawlowski <jpawlowski@google.com>
Cc: Johan Hedberg <johan.hedberg@intel.com>
Cc: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Masatake YAMATO <yamato@redhat.com>
Cc: Maxim Krasnyansky <maxk@qualcomm.com>
Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>

Lee Jones (9):
  Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
    connect()
  Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
  Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
  Bluetooth: hci_conn: Acquire connection reference when reusing
    scanning conn
  Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering
    devices
  Bluetooth: Cache parent socket inode for bt_seq_show()
  Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
  Bluetooth: SMP: Serialise identity_resolving_keys writers with
    irks_lock
  Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock

 include/net/bluetooth/bluetooth.h |   1 +
 include/net/bluetooth/hci_core.h  |  26 +++-
 include/net/bluetooth/l2cap.h     |   2 +
 net/bluetooth/af_bluetooth.c      |   4 +-
 net/bluetooth/hci_conn.c          |  47 +++++--
 net/bluetooth/hci_core.c          | 138 ++++++++++++++++---
 net/bluetooth/hci_debugfs.c       |  16 ++-
 net/bluetooth/hci_event.c         |  57 ++++----
 net/bluetooth/hci_sync.c          |  48 +++++--
 net/bluetooth/l2cap_core.c        |  57 +++++---
 net/bluetooth/l2cap_sock.c        |  24 ++--
 net/bluetooth/mgmt.c              |   8 ++
 net/bluetooth/smp.c               | 219 ++++++++++++++++++++----------
 13 files changed, 474 insertions(+), 173 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

