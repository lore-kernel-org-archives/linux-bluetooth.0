Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042389;
	b=XqV5VSaVoVhus8wO/B3dNmMOenRj1mshOMdLUoio/fNTV74ucpu9r5GgIABeabsHTv71
	 J0muvvOSi3r5A9719c5fx0Ke/0OW/11TdliCtGKUjUfveO1KRh/6rUODAB8S52rz2PrvC
	 +AVI03eikcwly0NTtYMbo4iLRs0ZrugC0yUYhBC9oZ7Ehe7XNt36oj2edwtOrxtdEHISQ
	 ug2anxMt3G3O0Jn+XN4CXU3pweF8TK9QaKsCEN19zgq4oOHCkEBh80Zd+gvgsIh+fP/eJ
	 TOhEjBqpSnSa76HterEPTKlcsieOT418s/xETV9qzvmiYVlwP15we+g5pYznu3mp45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oeMUtwl7aieZKHowl+3Q8TasDVyWATffOYbcIOSooes=;
	b=qAR1lLvGz4h3Zis4VQ9VFLw0tKSWmQG8Zylg1OQepMr03aLO1PA3ofzw1rvixKr+5zCf
	 nvwip2WhjasgbIBYrATWn0l9FhsU6vZrilK2VqCgDozWSUG7xSjoMR3CVcm9QbGVm6Z9D
	 6BvN2bvnZQsmrqmXX3ZVPdmq0/+fxZOJRhXoun64N3L7w/XOMM3Iy5bAEE2dKMYTOynBp
	 LK7i5rFKj7TYJeA4Y2TS3bB8jHHDQczLseSZdf1fUoEkfvSHMxMzgc7wsLVTkEroonChY
	 I4TzxFMaIoVVAPid/hf13Cs64xYwVGj53tElzxa9iGTl9NxbKk3/vGFjwu1ROKFWvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeKGVoO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D19606A31A;
	Wed, 23 Dec 2026 16:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeKGVoO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290121F000D9;
	Wed, 23 Dec 2026 16:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042389;
	bh=oeMUtwl7aieZKHowl+3Q8TasDVyWATffOYbcIOSooes=;
	h=From:To:Cc:Subject:Date;
	b=ZeKGVoO+K43CaOtZOclwuIiMfTtVi4zIt0X65WCQCZWqPzl0dizRkXA8ehPsGrxFY
	 xqG5nGm/QSuSVZQEfz+MOIiIp0NPOnK3vMDGMZKP2aPOETuCMScxiC5GbLt9YMdz63
	 bLdM0Htu6Pi2k/p5H2jmmqQFpP/q6xnd6holLlvjdgJbh/aW6TKX1Ev55Rpvu3g4Bh
	 5UZORck8ohkZBNclCz4i7SsD3jV3iq3BiDu0jr9gQCnC+361s6gZ0NPV2Ct/OsxMMw
	 F7y7zbpnIN8UG/xncp3YKL5Lh0G0FsVhqD+TRi9kP8Cz+rSCfGmDUWbMz5TD4kI9/A
	 teE1xm7XXxILA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>,
	Jakub Pawlowski <jpawlowski@google.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	linux-bluetooth@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Masatake YAMATO <yamato@redhat.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Subject: [PATCH v3 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
Date: Wed, 23 Dec 2026 16:10:23 +0000
Message-ID: <20261223161304.2290575-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

This series resolves nine issues across Bluetooth L2CAP, SMP, and HCI
covering socket teardown, SMP channel lookup, scanning connection
refcounting, procfs parent inode caching, unbound LE CoC mode
initialisation, debugfs unregister synchronisation, abort connection
pointer validation, and IRK/LTK RCU writer serialisation.

v2 => v3:
 - Rebase onto latest linux-next
 - Reorder the four clean v2 patches first (patches 1-4) as requested by
   Luiz Augusto von Dentz, and shorten subjects where needed for GitLint
 - L2CAP (patch 5): pair all L2CAP chan->mode stores with WRITE_ONCE()
   and lockless readers with READ_ONCE()
 - hci_debugfs (patch 6): synchronise vendor_diag_write() against
   hci_unregister_dev() using refcount-free hci_dev_srcu_read_lock() and
   hci_dev_srcu_read_unlock() helpers alongside hci_req_sync_lock()
 - hci_sync (patch 7): snapshot conn state/type/handle under hdev->lock
   after hci_conn_valid(), clear params->conn without double-dropping
   conn->refcnt and run hci_connect_le_scan_cleanup() before the
   fallback disconnect path, and preserve MGMT disconnect notifications
   in hci_le_conn_failed()
 - SMP IRK/LTK (patches 8-9): cover both LE and BR/EDR CTKD in
   smp_cancel_and_remove_pairing(), prefer exact hcon->dst matches while
   handling RPA-to-identity address transitions in unpair_device(),
   publish list_replace_rcu() before cleaning up stale identity-address
   duplicates in smp_notify_ltk(), and zero LTK key material via
   call_rcu()/kfree_sensitive() with rcu_barrier() in bt_exit()

v1 => v2:
 - Rebase onto latest linux-next
 - hci_conn (now patch 3): release params->conn before overwriting it in
   hci_conn_params_set() so a replaced scanning connection reference is
   not leaked
 - hci_debugfs (now patch 6): hold hci_req_sync_lock() around the
   HCI_UNREGISTER check and HCI_QUIRK_NON_PERSISTENT_DIAG handling in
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
Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
Cc: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Masatake YAMATO <yamato@redhat.com>
Cc: Maxim Krasnyansky <maxk@qualcomm.com>
Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>

Lee Jones (9):
  Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
  Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
  Bluetooth: hci_conn: Take reference when reusing scanning conn
  Bluetooth: Cache parent socket inode for bt_seq_show()
  Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
    connect()
  Bluetooth: hci_debugfs: Synchronise vendor_diag_write() with
    unregister
  Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
  Bluetooth: SMP: Serialise identity_resolving_keys writers with
    irks_lock
  Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock

 include/net/bluetooth/bluetooth.h |   1 +
 include/net/bluetooth/hci_core.h  |  28 ++-
 include/net/bluetooth/l2cap.h     |   2 +
 net/bluetooth/6lowpan.c           |   2 +-
 net/bluetooth/af_bluetooth.c      |   7 +-
 net/bluetooth/hci_conn.c          |  63 +++++-
 net/bluetooth/hci_core.c          | 173 +++++++++++++--
 net/bluetooth/hci_debugfs.c       |  23 +-
 net/bluetooth/hci_event.c         |  59 +++---
 net/bluetooth/hci_sync.c          |  83 +++++++-
 net/bluetooth/l2cap_core.c        |  93 ++++----
 net/bluetooth/l2cap_sock.c        |  34 +--
 net/bluetooth/mgmt.c              |  46 +++-
 net/bluetooth/rfcomm/core.c       |   2 +-
 net/bluetooth/smp.c               | 339 +++++++++++++++++++++---------
 net/bluetooth/smp.h               |   2 +-
 16 files changed, 712 insertions(+), 245 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

