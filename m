Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527118;
	b=rOMyM1fpHiJeo614+x5c+mHlKwfW0kumj7whuBWMiep4MGfyn6mKZeRmUhTHPBno4Oyj
	 K26c4ftu1cgJFc0Yrz3tYg28A7KIcejLD6zmQDGXSMex95XHitIXFiaPR9vWwAvqeXwg6
	 K8jzf9TDFYMvRY7+mRc9WR71ZZhcVHlmekQEacUkYSEpxyZorpcmN7nJfd0nCR9o0+9an
	 H3s6M4ibbeO4ODIFGPrpTpfUEj5rwDIuiy0hmwOLCthR/AVuDPqSUMa7kp3kqNIV04e63
	 ZVXD7sbd5yRi2vtVQrUmMnPldDRi4XxJylqcUNufb49dpYisTIUodx3I1WHEaFqbSHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527118;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ngPbT3OL6vbSmMw7p+6myiEBcTQ9xvMKgUUR4nioS5U=;
	b=NOXJPB7wCa8j/E1+j/OBOmrCZ98eUaJzXOAbmrml1EX4ByNyVMuSeH7ByOsG9ULNVwS6
	 pvu5D9NYfJQl6OUNyg1fBz/PalYmgLDnfQ7p2K9LbW5XdehD9lZ97BZyafSjE4teYGZ8i
	 sWZEwJEFMX+yaY4kempnyHtzdVosBx4nVaHvl4r/+UyRXc6lc0LKieqjiPej0S90zg5Ew
	 JR6clLRxv33U1kKmDoFeHVhh++u90qZD5cb8hwtqSRS1bKir1Q+72RC3l716HLx5Hdt+r
	 TNLh/mcuu1WdJ5RhBqLmzAwqkHcMGG5jXDwcAgOwkfhSTnpIxJuBk6R8OEKDmeZMisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lQeWwi/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593CB606A337;
	Thu, 17 Dec 2026 17:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQeWwi/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787241F000D9;
	Thu, 17 Dec 2026 17:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527118;
	bh=ngPbT3OL6vbSmMw7p+6myiEBcTQ9xvMKgUUR4nioS5U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lQeWwi/1dz0mjnWi8ZR6OU4LaWlKQ+1WQeuXyV/ahpE4pr4xFHFdWqRr5nthVRy/6
	 mHo+gjSLIvyLSnh7oxRcu3xhC0xN0nRYdcSwoXeOpTn7Af3EFCEtTS5nyxIwKOXxLa
	 lZ6+mGB2/Qzm39oTNNphif4WiISkUYXnFRgGXPAsZAiqk9Owf1TTYNcfYKi5cIuWwu
	 4zaZQXwo7vK/rV4hjMGA2dbN2YCrR63LDlwxTsX3tqrMf9bfX4Uo6EoYGvqgqMEsu6
	 YbP4Cza7RSXyw/FAsl6+RsKJlhVwEzZbCoH0fpokTIwU4x2VXrIaEN8NZbE0BecbKN
	 e9XIOyyc+pnBQ==
Date: Thu, 17 Dec 2026 17:05:12 +0000
From: Lee Jones <lee@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>,
	Jakub Pawlowski <jpawlowski@google.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Masatake YAMATO <yamato@redhat.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Subject: Re: [PATCH v2 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch
 2)
Message-ID: <20261217170512.GZ87716@kernel.org>
References: <20261217122930.2573814-1-lee@kernel.org>
 <CABBYNZJ5NxUmbLNOcTA9YqqbuYNO6_PTW=A4gNf2R0dRutv1oQ@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABBYNZJ5NxUmbLNOcTA9YqqbuYNO6_PTW=A4gNf2R0dRutv1oQ@mail.gmail.com>

On Thu, 17 Dec 2026, Luiz Augusto von Dentz wrote:

> Hi Lee,
> 
> On Thu, Dec 17, 2026 at 7:29 AM Lee Jones <lee@kernel.org> wrote:
> >
> > These issues were reported by Sashiko.
> >
> > This v2 series addresses the review findings on the second Bluetooth
> > batch, rebased onto latest linux-next.
> >
> > v1 => v2:
> >  - Rebase onto latest linux-next
> >  - hci_conn (patch 4): release params->conn before overwriting it in
> >    hci_conn_params_set() so a replaced scanning connection reference is
> >    not leaked
> >  - hci_debugfs (patch 5): hold hdev->lock around the HCI_UNREGISTER
> >    check and HCI_QUIRK_NON_PERSISTENT_DIAG handling in
> >    vendor_diag_write()
> >  - hci_sync (patch 7): keep routing BIS/PA links through
> >    hci_disconnect_sync(), fall back to local cleanup for non-BIS/PA
> >    connections with an unset handle, and disconnect connections that
> >    acquired a handle while cancelling or rejecting
> >  - SMP IRK list (patch 8): update existing IRK entries in place under
> >    irks_lock (mirroring link_keys_lock in commit e428ab70fb33) so
> >    readers holding hdev->lock across sleeping points cannot observe a
> >    freed entry, make hci_add_irk() void, and call hci_remove_irk()
> >    after releasing l2cap_chan_lock
> >  - SMP LTK list (patch 9): make hci_add_ltk() void, copy immutable LTK
> >    fields under ltks_lock, remove the newly added LTK on OOM in
> >    smp_notify_ltk(), unlink active SMP LTKs and run hci_remove_ltk()
> >    after l2cap_chan_unlock(), return key encryption size by value from
> >    hci_conn_key_enc_size() under rcu_read_lock(), drop stale
> >    identity-address duplicates, use kfree_sensitive(), and document the
> >    locking rules
> >
> > Cc: "Gustavo F. Padovan" <gustavo@padovan.org>
> > Cc: Andrei Emeltchenko <andrei.emeltchenko@intel.com>
> > Cc: Gustavo Padovan <gustavo.padovan@collabora.co.uk>
> > Cc: Jakub Pawlowski <jpawlowski@google.com>
> > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > Cc: linux-bluetooth@vger.kernel.org
> > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > Cc: Marcel Holtmann <marcel@holtmann.org>
> > Cc: Masatake YAMATO <yamato@redhat.com>
> > Cc: Maxim Krasnyansky <maxk@qualcomm.com>
> > Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
> >
> > Lee Jones (9):
> >   Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
> >     connect()
> >   Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
> >   Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
> >   Bluetooth: hci_conn: Acquire connection reference when reusing
> >     scanning conn
> >   Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering
> >     devices
> >   Bluetooth: Cache parent socket inode for bt_seq_show()
> >   Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
> >   Bluetooth: SMP: Serialise identity_resolving_keys writers with
> >     irks_lock
> >   Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock
> >
> >  include/net/bluetooth/bluetooth.h |   1 +
> >  include/net/bluetooth/hci_core.h  |  26 +++-
> >  include/net/bluetooth/l2cap.h     |   2 +
> >  net/bluetooth/af_bluetooth.c      |   4 +-
> >  net/bluetooth/hci_conn.c          |  47 +++++--
> >  net/bluetooth/hci_core.c          | 138 ++++++++++++++++---
> >  net/bluetooth/hci_debugfs.c       |  16 ++-
> >  net/bluetooth/hci_event.c         |  57 ++++----
> >  net/bluetooth/hci_sync.c          |  48 +++++--
> >  net/bluetooth/l2cap_core.c        |  57 +++++---
> >  net/bluetooth/l2cap_sock.c        |  24 ++--
> >  net/bluetooth/mgmt.c              |   8 ++
> >  net/bluetooth/smp.c               | 219 ++++++++++++++++++++----------
> >  13 files changed, 474 insertions(+), 173 deletions(-)
> >
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
> 
> Sashiko flagged more problems:
> 
> https://sashiko.dev/#/patchset/20261217122930.2573814-1-lee%40kernel.org
> 
> I suggest you to move the clean ones to be in the beginning in next
> version so we can start merging them since it takes quite a few tries
> to clean everything with sashiko nowadays.

This is all very frustrating.  Sorry for this.

Sashiko runs clean locally before every submission!

-- 
Lee Jones
