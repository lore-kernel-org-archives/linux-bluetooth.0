Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528638;
	b=ieNkRDIY3Q/FsYCWCGSPyx/HTX2cvFcTwicVagSgia2/wHkLVlKQF4ZcvCIM4l5AjmMG
	 qYClgxqcVHJ9he6mXeY3HjqaznEfIcd9994lKRbIkE2DzMiIbwaZPyeYXjqJZ6NOD9vVP
	 LSjviLyInYLKtLhoPtkmKtlmbkAw0YIy5/w4eW3sC8PyvBfb6Ur10mZ4qy+tly0N9mZDn
	 EagLWqSwT1ydlzWH3+jtlcNnqnayu2/O8ZXK4ocsvSl1w23mu/3c7Kb7UXNbdnjxYAcuV
	 qa64ODsJd3quJilIypIfFWX2+rmEGdWfTrXy3xWDKickFGhPOUATYRqviH8wKI1B/PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1vaYl1oXyiZV+AEGIppaqp44WB48Yda8xwNbEL+jbLw=;
	b=d/ul4G68/jOGPrb24Gr0ZebjGUfI6aCgFZaS+hgmTS49d3CcaTsnubOOd0mcwFQ8mggg
	 WMN/wyU0Sp0fPwJXnuvT8y2LMFK+g3oz6+0CG1CewV65V6o4f0aTTnrniiCZExV14tazd
	 /Dg76SmOirN8od8y8rp2giikAnT5019O8lrWMiFLx/K6zlsJ/WQh4EmzyZNLnVZXkEQD+
	 ln8DUsQ5W3f31b7fAX3txPpKlS1qw9emdlrPUepXXG02MJbQL2+03HDYJ+RkSkEXOMpB6
	 0FPXwnAM3G7bE7knWHNZ6Y2HBBbc0O0TBz9VRX+0YSH8uLDL9a/aK0tTX7YiqHdC5rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3crofJJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF75606A695
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF75606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3crofJJ
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-680b0717916so1070957d50.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:30:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528637; cv=none;
        d=google.com; s=arc-20260327;
        b=bBZaJHGIvm9V1aLWUUItsJZNsx64qz1QkKNqRHeTwZSuh634w9OuFNa0dibrW0Xpt8
         3+o/z41Dsb6brqw98dTgz64trqFJ8dQb7mgk0FsCXhGmGVyA9FTKjlkQpghelHPj/SmD
         +7Ce4q3j9jr5IpD54RAW/epMOKx/0WhFVurTWvGtJ/MD2UFt4j+ow4pdvrwjyF8Blq9w
         PZVqcQWTPqC/twdYF8OQuXHwR/y9/RDac/buYYne8LUIxBArQeD2GLNv5OhweDEB137y
         LakWJq41hWZBH9VVYrWp1FeClSpGaosETq9LN3mHPkyyUDv8CVc6OoJT+HiyGKrXeHMv
         d2tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1vaYl1oXyiZV+AEGIppaqp44WB48Yda8xwNbEL+jbLw=;
        fh=icQmjbvq9O3fzNh4LUkZ7ZVt/tkAK/xWnq6U5UjOs7Q=;
        b=W87SI4A54/vOiM/igIPQR4guJgv8zd57x9LhX+1xOBj51+vxQnkX8ozp0fQ7xKIyCj
         Mq5q/rd/uDDrOk0jwDBgFR29kFb6wCHkuvT6cLbipooyABotOX3bcKkKi69bJl1Eheir
         tQTO5kB3I1c3QY/dzlafw5y/kNXgYnRw86S9bYDmv1oZcDRz5mMh1K2ymUoR+SOWtnB/
         IcpJQjtM4FCyBM1trjhUwGy3wjNSUpsBnPOtQvUswyKSA7i4zfjzQFzeVYJhkLjn5hHY
         uPsltO0vHDrse7oY/+GVzBQT7J3SAj0R7GOlD7eDBy1IqPF7XgMYP6FUKxkyTDiszpk5
         NUxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528637; x=1798133437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1vaYl1oXyiZV+AEGIppaqp44WB48Yda8xwNbEL+jbLw=;
        b=T3crofJJRmJYz/VUPyc9sQhbMSQXlH4p2f6E2ttkEGOjbn7V4AI5rnBiyoTjXQmx97
         EvsQzrAB34ZsB9c5lLDHPtnMfibkYA/vmSFhP3O+4UpSPjcaKEe79XCTF+DWivUaW+pz
         MJX01Gwdk9A0vro0647Cecz6d5kb2hsPCjJcaMcOU0M5T8m1GhWmfA3c5ffDh19tyFYr
         Z7Vf8IVbqNs7E/+jl50Ph0qiUDnmKH2BhxJmLsSprdFFjLGM135ew1gizhAxRClOQ8e6
         M8cwSk98n+WBA/ZLt3xIYPd47OusMTQDrIih8ollpfEgqPClty2s2bzET0yo/YddXlZ3
         ZU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528637; x=1798133437;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vaYl1oXyiZV+AEGIppaqp44WB48Yda8xwNbEL+jbLw=;
        b=QmdaF8RzIGaZ6ORkEaHhU3U+TWr2y2v+Hvo0SNkabWi/tA7DSEFQhRMjSlbyScy576
         Cssq5i4zTP+7hHI53brOr7SB4d4PqF+lSGllW8hpoel/+fSVoBL3mgrhB38ftA2bSyUN
         lIIoyUZ2Qfm4xX3r8AO923m1icQnm7/qZ8Q5Hvoc1QyDJgQ/tPfxIEZVTqzVggOpKQob
         6jnNXzpcpujzxW17ciklgUv3qETXwVcVBwfZeagKsAWbGnl6RurD8ZYAJuKOrMFZxf1f
         V+e1s0/T9evU2Y2MJ16w18HyQrsRfl5FM1Rx9aPlhWtTFjldDaRTM2+cp5sR0PBYenQz
         xOOg==
X-Forwarded-Encrypted: i=1; AL+hErGpbpl4QK1kuxKmYMtVMzVxyG9pCZA3LB9+HYrTiV1bhfWDQ94GhzvZc3mUBpNMtuJmW81igekLYvvONG4GjkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrLf/uc0d+liTKAAxInh+33m/SO9mC8g/OpMfRLRkmuTBm6WLh
	TByB60dgEiNJu019NhBJ3A7oMb/hnYrG2L7dsBCs+lz7PDx+AJ2tP3PSBgdDwpWwtT/QRPHX7M7
	8flAe6dqoFMw8NQWAkHbEjG4BA6Rv8ms=
X-Gm-Gg: AZFdTZerIChTBpfIN7mOqgP1JdA4cRHRvr7mdr6/GHTzj6zVYbtEc4RlyO+55ME8NjU
	9toNOtgvWPbmv+b2jlNsDy8oiNdPGCwBXAC6Sj+lsXrJia8XZVgGBzQEfedmTYqdkXZJVXvAotR
	0G3ytsAvijaXUZLZ4qpL+INTOdByaiX2LAaU8YW4s6woy1l78/GogoOctZK5z9IZ3A85dBNGg2X
	6oN7SksUBBAdufglr2FojzxiWjZyTv6ws05ITPOTtz0Ybfz2WHyWqirtm52NJsEdFx25ICcyeeq
	hVO5t1YaNziBFHMDzB6Q9Oh9s38oxx1mctTYdoPYxz0ZXu/2Jv+Pw95a8MgYU7UN8xnTscgBrL3
	8WJv5Uc3szpHa6/jAl4fEzqGwzcqSGMQ4MsfwX4upWi4QXFv9L01+uqobtzy9NkjwQJ23MOPhPW
	MOlGx/BCNvuaDmZKvi6bWnFj8vOH0gaS/4Zq+/39AWN/Jujw0EGmHnaPwYIFoWj7fOB5RLKGFsq
	oTUFs+k
X-Received: by 2002:a05:690e:1382:b0:67d:a221:7c5f with SMTP id
 956f58d0204a3-680bd5c682emr808436d50.79.1797528637018; Thu, 17 Dec 2026
 09:30:37 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217122930.2573814-1-lee@kernel.org> <CABBYNZJ5NxUmbLNOcTA9YqqbuYNO6_PTW=A4gNf2R0dRutv1oQ@mail.gmail.com>
 <20261217170512.GZ87716@kernel.org>
In-Reply-To: <20261217170512.GZ87716@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 12:30:24 -0500
X-Gm-Features: Aa3M54oWpgAtX1Qw8gnLXzNfXFRD8qIj5JZ5tY8EBXyQwIRSVII05HEQe-CzZ_w
Message-ID: <CABBYNZKd79X0d=4R0b+Tr4dK5n46njYkGs9mt8cWHUtQHbaXvw@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>, Jakub Pawlowski <jpawlowski@google.com>, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Masatake YAMATO <yamato@redhat.com>, Maxim Krasnyansky <maxk@qualcomm.com>, 
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Thu, Dec 17, 2026 at 12:05=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> On Thu, 17 Dec 2026, Luiz Augusto von Dentz wrote:
>
> > Hi Lee,
> >
> > On Thu, Dec 17, 2026 at 7:29=E2=80=AFAM Lee Jones <lee@kernel.org> wrot=
e:
> > >
> > > These issues were reported by Sashiko.
> > >
> > > This v2 series addresses the review findings on the second Bluetooth
> > > batch, rebased onto latest linux-next.
> > >
> > > v1 =3D> v2:
> > >  - Rebase onto latest linux-next
> > >  - hci_conn (patch 4): release params->conn before overwriting it in
> > >    hci_conn_params_set() so a replaced scanning connection reference =
is
> > >    not leaked
> > >  - hci_debugfs (patch 5): hold hdev->lock around the HCI_UNREGISTER
> > >    check and HCI_QUIRK_NON_PERSISTENT_DIAG handling in
> > >    vendor_diag_write()
> > >  - hci_sync (patch 7): keep routing BIS/PA links through
> > >    hci_disconnect_sync(), fall back to local cleanup for non-BIS/PA
> > >    connections with an unset handle, and disconnect connections that
> > >    acquired a handle while cancelling or rejecting
> > >  - SMP IRK list (patch 8): update existing IRK entries in place under
> > >    irks_lock (mirroring link_keys_lock in commit e428ab70fb33) so
> > >    readers holding hdev->lock across sleeping points cannot observe a
> > >    freed entry, make hci_add_irk() void, and call hci_remove_irk()
> > >    after releasing l2cap_chan_lock
> > >  - SMP LTK list (patch 9): make hci_add_ltk() void, copy immutable LT=
K
> > >    fields under ltks_lock, remove the newly added LTK on OOM in
> > >    smp_notify_ltk(), unlink active SMP LTKs and run hci_remove_ltk()
> > >    after l2cap_chan_unlock(), return key encryption size by value fro=
m
> > >    hci_conn_key_enc_size() under rcu_read_lock(), drop stale
> > >    identity-address duplicates, use kfree_sensitive(), and document t=
he
> > >    locking rules
> > >
> > > Cc: "Gustavo F. Padovan" <gustavo@padovan.org>
> > > Cc: Andrei Emeltchenko <andrei.emeltchenko@intel.com>
> > > Cc: Gustavo Padovan <gustavo.padovan@collabora.co.uk>
> > > Cc: Jakub Pawlowski <jpawlowski@google.com>
> > > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > > Cc: linux-bluetooth@vger.kernel.org
> > > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > > Cc: Marcel Holtmann <marcel@holtmann.org>
> > > Cc: Masatake YAMATO <yamato@redhat.com>
> > > Cc: Maxim Krasnyansky <maxk@qualcomm.com>
> > > Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
> > >
> > > Lee Jones (9):
> > >   Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
> > >     connect()
> > >   Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
> > >   Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
> > >   Bluetooth: hci_conn: Acquire connection reference when reusing
> > >     scanning conn
> > >   Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering
> > >     devices
> > >   Bluetooth: Cache parent socket inode for bt_seq_show()
> > >   Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_syn=
c()
> > >   Bluetooth: SMP: Serialise identity_resolving_keys writers with
> > >     irks_lock
> > >   Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock
> > >
> > >  include/net/bluetooth/bluetooth.h |   1 +
> > >  include/net/bluetooth/hci_core.h  |  26 +++-
> > >  include/net/bluetooth/l2cap.h     |   2 +
> > >  net/bluetooth/af_bluetooth.c      |   4 +-
> > >  net/bluetooth/hci_conn.c          |  47 +++++--
> > >  net/bluetooth/hci_core.c          | 138 ++++++++++++++++---
> > >  net/bluetooth/hci_debugfs.c       |  16 ++-
> > >  net/bluetooth/hci_event.c         |  57 ++++----
> > >  net/bluetooth/hci_sync.c          |  48 +++++--
> > >  net/bluetooth/l2cap_core.c        |  57 +++++---
> > >  net/bluetooth/l2cap_sock.c        |  24 ++--
> > >  net/bluetooth/mgmt.c              |   8 ++
> > >  net/bluetooth/smp.c               | 219 ++++++++++++++++++++--------=
--
> > >  13 files changed, 474 insertions(+), 173 deletions(-)
> > >
> > > --
> > > 2.98.0.rc1.278.g4ba0cf19fe-goog
> > >
> >
> > Sashiko flagged more problems:
> >
> > https://sashiko.dev/#/patchset/20261217122930.2573814-1-lee%40kernel.or=
g
> >
> > I suggest you to move the clean ones to be in the beginning in next
> > version so we can start merging them since it takes quite a few tries
> > to clean everything with sashiko nowadays.
>
> This is all very frustrating.  Sorry for this.
>
> Sashiko runs clean locally before every submission!

You are not alone here. I'm not sure what is going on, but Sashiko
started to be really paranoid lately, I don't see it flagging
pre-existing issues anymore either.

> --
> Lee Jones



--=20
Luiz Augusto von Dentz
