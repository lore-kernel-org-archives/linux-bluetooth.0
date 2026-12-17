Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524953;
	b=BrkpSYPgucf4sKTyQ31qaqG3F8TDL+AhvAj0xhYrSj9olyympy7EGnqYR70BjSW9SrER
	 Gv7NyIswu8aQaTnnJVQzmc5y6IjiZJuyBidQgU1RRx60VAPc+VgAyiXzL61WinAxeIvi5
	 36sQbsUV+xRhHrrDjT3MMvLQfui65aB+ayL8/y5rxM9PVuEy9ou+h6skbUDcxZZQ4tDoH
	 1vv1Q4KAfMmX6lfBpR1Mxx6Sij0RfDGOCNMqcprdFJT8L4dBxapXkMA0RidPp2W6YaSyj
	 aEr90S/gVGz0LaKxfFuC4jLGCbcaDcKS5xan9YSCVOZnrPg4JPixPiknG6d3vr0M43g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k+x4my1Mw1NBBHXx2KPT5QC8Ea5ndYonLljDsky1sh4=;
	b=bKqL+bhq61LU1Ufcpdh6JrMBE1f3Jy8p7yjkDKCtm9blYBn0krHcqDkGdUMPHZMY3fj1
	 VVYIOQJZDqtj1WgsAUI+a9LpRGaIb6u/eMcV6+/9U7R63YwzDzA4zYchaiOy3AJIWs0m4
	 Y3nXreHlHktnAFS1qlBoMd/zCTJ+NLLsZ7KMC3LYNWqt9LxvHaoqn4Hn4jcwteqnil8q0
	 B8+vheMZO/O0jAU8yXaYguD4IPkRXfiiFaiYsWvrpZZ8JTLFRoOsd09q+lH+sAaC3pmqG
	 IbqAkdcDlimeKvlO7LI44jY5a1ZqIlpWDikwt0xUTYmC7bzd0W4Dqr+aQYfmS29DAow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AH4brC1J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6F4606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6F4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AH4brC1J
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6806c12999fso911613d50.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:29:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524952; cv=none;
        d=google.com; s=arc-20260327;
        b=pUVHotQZ+DLJhfQswSGTpB+NqwgIwCT+7qEfF5TebxC5va3oQklmBWM7HIjKB4U/gn
         GUv4WkCEZyXh+e7xH0SuWGd8DMRizjwRwEizfstY57rFjLalWHk+R9A5ahjC846g+hzE
         p3xcTHSlzH9lYDchzG0SFqZAmIwwxKKmyJxBN1R+bmeB5YlM9YXk3sCH4WmkuPNfr5VO
         WkEQ0KED9OWzlcpbD6gUmQqunmb7GvU+iDbYGNmaRO9gNIYI/wexEQtFExhCZ0Ovptti
         KnWRsZVK8BIL5BCmLAKLsSeEq7opuzwDQLShSUcUrvjaeGHCpFGxdEppqimkXv8cmfuU
         rdKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k+x4my1Mw1NBBHXx2KPT5QC8Ea5ndYonLljDsky1sh4=;
        fh=XgzqpRkd1JJH+3rRpjY60xMRT4mWJdYLuA/UQyKyNmM=;
        b=UuGuODYXxrPgb7eSdVWSnzJzHVf0sy2LAqaLi5hVTDxJKMs9O+qClq6zQI0fkYW8S/
         y3ceVu/wt7vMH33TnH5h3UiROTTw7jWXnprvXEScz/MCeGmNar4XGqTT5EB473ZzX+c4
         sIeoo+yGTAul5zw06Lg/zn3BISUEoDNbWzzF9E6dm2IX73SZu2AVGWxrpGJyI1f5IE62
         ofV459302DRIE/HGzoS7JXfczUQPTZFt5OskFvIiqx9Q48/4ghsDILP2Pa7VYiEltwBu
         BpYod9cjLMxIb0jim/jT22v2VZkCH50H/l337yO1dJkuY4N7JqfgNf4M/oPkmJfhqwDj
         k7Ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524952; x=1798129752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k+x4my1Mw1NBBHXx2KPT5QC8Ea5ndYonLljDsky1sh4=;
        b=AH4brC1JiKzMoX8G3RQYJJczsKcIULVfjBddxhya1ZGbFr4ghaKHsQL7DPNJP5x81z
         3O6/XSZa399JfUlPC+rUsSn0JqHSKWapxVz5LI5nXuUnCSYIZW8rWI2at+n418ZVfUWq
         XuB2sArTOnaPeQhEordz2aTiHB1X/1Sdm6u5zGO0npn3+23qIy7gCH4KW4WMTJeWAsF2
         ASjtmwiHCt8/5IU6sHAlkQgX8x2SCElPPOFyuGevf9Ijz8Je29mWtD3zl3U0x6eTAPIM
         K97z4/FTiAgKAOwIEnF03Hx2b6r8W+JiXGI3QJpuPmHO681bXFtcdzHJnUVHmcC9Bo3R
         qrnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524952; x=1798129752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+x4my1Mw1NBBHXx2KPT5QC8Ea5ndYonLljDsky1sh4=;
        b=OJO+0A7wEZRofcELt05w7ElRoIid1PMqGPfjcbirNxZ/cX0D9l5pFRTjol7Ou6mUky
         6FwoGZXg2sYfxj8LLLVNc9L/7/Ny1WdWCFSS4BD79/eHnUThohLOrJEYDNmo5esLopjM
         qRkxIARvEh4N2ScrJnEU4r4rssekBbv+bC0CyC2J29/gMDDzzFn78nNMItDkCOak1pfY
         YKJ6ZIu9xZzIkYiK+s5OyeWqjN338Cd0YV+jhspK8gD8VDywIPrfRB9/Ql4MZdWJjdsJ
         F6r0XCy9cIGHGzJeI8ciAoZOdTMhyU3Tqrlrlo/ZjsJ06o4BedN3VE2+1YyZdkYCzAnW
         OsdQ==
X-Forwarded-Encrypted: i=1; AL+hErF+eucl+9bLpGzabXqZqXdMavw9+/drie0fkzF4gMzBntiy8XH8VzlbleDlm7t3jVILeP92maTeGlP4lnDUyCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVctXE+qCaieM2MQb0SxpKER0RmBz8if9Z/lzmPiPJcEtUQgqV
	FFQ7gUF5+E3vU8Cus3hJhrccXa5/gLRCLP310vB2j8gIav7NRRs46y5piBx9D9X0Nqb64EVMi3Q
	Jnvp2LOCZb6oTY4IH1wN2RasGwTyLDNM=
X-Gm-Gg: AZFdTZdzY110g5yFXXP9Hdig//kSFul20d/SRMZiX+3m6p3+yFS60mypxk+qRb6sB5I
	xPxOzoLVnqu+1kHB79FJc+wS39E3/cjHFBChXofiUI0TWxVQenMSZ+raF7LXuzBhBZjlOeNxMVk
	toJZ0yzHmMvfPoxyMoIhMAZM67tPVsb3pRrRT2DYISlW2JD1kozshVAsUbyqprypoFQ8eY9gbQ4
	YkoY2TxSSbMCKGMbvkuH3JIMcctCOQkWsLZ3lMQgQiMTnPKdrcln5mRMwDB5qymtAeAhW+tgUM3
	JKZ+T23RGZ7CNNTZoA4gCOnp+8/3HxNwxTY0iTLPDWkwKiuFdq41Pu03iCeJMt4cRnE4+iJ7eJw
	4xM/ufoX2ms+1PsI5UxIs+vuH5fRh2j2s1CdHY9aq6cXyLtLKErglpl7OLqY0RG4Ajiv3Y/jLn1
	BLFS0PYELbkPpCwJmZigMj2MflifGii1o7Jb0Q4wvY2c19fci4Eg7WMkcmz/kRDJrLhG6xPABz5
	wNUHqeF
X-Received: by 2002:a05:690e:484c:b0:67d:ab75:a924 with SMTP id
 956f58d0204a3-680bd4b2961mr570052d50.45.1797524952022; Thu, 17 Dec 2026
 08:29:12 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217122930.2573814-1-lee@kernel.org>
In-Reply-To: <20261217122930.2573814-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 11:28:59 -0500
X-Gm-Features: Aa3M54p8nuzt4YVYMUG_KHVwub788p5i3GI-hk_eOtGmfq79nVTjxKoRxDWY7hg
Message-ID: <CABBYNZJ5NxUmbLNOcTA9YqqbuYNO6_PTW=A4gNf2R0dRutv1oQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Gustavo F. Padovan" <gustavo@padovan.org>, 
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>, 
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>, Jakub Pawlowski <jpawlowski@google.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, linux-bluetooth@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, Masatake YAMATO <yamato@redhat.com>, 
	Maxim Krasnyansky <maxk@qualcomm.com>, Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Thu, Dec 17, 2026 at 7:29=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This v2 series addresses the review findings on the second Bluetooth
> batch, rebased onto latest linux-next.
>
> v1 =3D> v2:
>  - Rebase onto latest linux-next
>  - hci_conn (patch 4): release params->conn before overwriting it in
>    hci_conn_params_set() so a replaced scanning connection reference is
>    not leaked
>  - hci_debugfs (patch 5): hold hdev->lock around the HCI_UNREGISTER
>    check and HCI_QUIRK_NON_PERSISTENT_DIAG handling in
>    vendor_diag_write()
>  - hci_sync (patch 7): keep routing BIS/PA links through
>    hci_disconnect_sync(), fall back to local cleanup for non-BIS/PA
>    connections with an unset handle, and disconnect connections that
>    acquired a handle while cancelling or rejecting
>  - SMP IRK list (patch 8): update existing IRK entries in place under
>    irks_lock (mirroring link_keys_lock in commit e428ab70fb33) so
>    readers holding hdev->lock across sleeping points cannot observe a
>    freed entry, make hci_add_irk() void, and call hci_remove_irk()
>    after releasing l2cap_chan_lock
>  - SMP LTK list (patch 9): make hci_add_ltk() void, copy immutable LTK
>    fields under ltks_lock, remove the newly added LTK on OOM in
>    smp_notify_ltk(), unlink active SMP LTKs and run hci_remove_ltk()
>    after l2cap_chan_unlock(), return key encryption size by value from
>    hci_conn_key_enc_size() under rcu_read_lock(), drop stale
>    identity-address duplicates, use kfree_sensitive(), and document the
>    locking rules
>
> Cc: "Gustavo F. Padovan" <gustavo@padovan.org>
> Cc: Andrei Emeltchenko <andrei.emeltchenko@intel.com>
> Cc: Gustavo Padovan <gustavo.padovan@collabora.co.uk>
> Cc: Jakub Pawlowski <jpawlowski@google.com>
> Cc: Johan Hedberg <johan.hedberg@intel.com>
> Cc: linux-bluetooth@vger.kernel.org
> Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> Cc: Marcel Holtmann <marcel@holtmann.org>
> Cc: Masatake YAMATO <yamato@redhat.com>
> Cc: Maxim Krasnyansky <maxk@qualcomm.com>
> Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
>
> Lee Jones (9):
>   Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
>     connect()
>   Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
>   Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
>   Bluetooth: hci_conn: Acquire connection reference when reusing
>     scanning conn
>   Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering
>     devices
>   Bluetooth: Cache parent socket inode for bt_seq_show()
>   Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
>   Bluetooth: SMP: Serialise identity_resolving_keys writers with
>     irks_lock
>   Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock
>
>  include/net/bluetooth/bluetooth.h |   1 +
>  include/net/bluetooth/hci_core.h  |  26 +++-
>  include/net/bluetooth/l2cap.h     |   2 +
>  net/bluetooth/af_bluetooth.c      |   4 +-
>  net/bluetooth/hci_conn.c          |  47 +++++--
>  net/bluetooth/hci_core.c          | 138 ++++++++++++++++---
>  net/bluetooth/hci_debugfs.c       |  16 ++-
>  net/bluetooth/hci_event.c         |  57 ++++----
>  net/bluetooth/hci_sync.c          |  48 +++++--
>  net/bluetooth/l2cap_core.c        |  57 +++++---
>  net/bluetooth/l2cap_sock.c        |  24 ++--
>  net/bluetooth/mgmt.c              |   8 ++
>  net/bluetooth/smp.c               | 219 ++++++++++++++++++++----------
>  13 files changed, 474 insertions(+), 173 deletions(-)
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Sashiko flagged more problems:

https://sashiko.dev/#/patchset/20261217122930.2573814-1-lee%40kernel.org

I suggest you to move the clean ones to be in the beginning in next
version so we can start merging them since it takes quite a few tries
to clean everything with sashiko nowadays.

--=20
Luiz Augusto von Dentz
