Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674692;
	b=vQJirPUStWgkqoUfKS6z2cAxbPz2TdNa/Zoki9RJxqkt55zI7fXwZR/E/8I3XGuOUF24
	 NWlZP7P++/OSlj4VuAZcKTv4qKK9aIAZpW1VRrQwK6aj0BojKRJ4jo44r78IWi3aUD/PE
	 CeOv83G63IlWY36tKyqxe4WXQ4fBv+Q0EtV5cUaH5vJkTc242g4Fuvsx2ZGY0+KYr2G3i
	 AqprL8N5AjR0QCgsQUcqNI7QpQ/cdDpiC28pP5D2DMBx7wfQ26lSHlZRz2Ybx6t12iXtu
	 Q0QNqRnLEjdTJ3e2hxG70N6H74iKXE5tg5JLKEbqfQsTqk33Gp7SjhrrlFa3fEWPqgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5m8JmeIeB/D9jJ3kGYYgqQ4ONuLt2KlFg11ctmTzhA8=;
	b=zxalysnFrQ68iftuHMQbHosH5tDAeYMMhptzVhgE7MEyNhJTXnVMEsyJaBkNqELUhFV9
	 xW+c2QSogOSNiqNUk3DdfSScm/dra6EFNEGukQaLTK/AolnSWn9Wh/0nkvgOvm9zRtf84
	 45Gg9KuDg9CpWSumPY97cUdrlaJmNPfKs7ISBufn9eXjtT4neYvruJx6/Z0JvpiG47p7w
	 DJmGuYbweU3XGzqsQL30+jiWBlWghK7NyIUxLYJk+S1vEWeYUf4jmTCAttAYyQ/Djtziu
	 kVW53qaQL41tajWvSait7QcBl2CCGbp9EwVHRO6Q9q3zAXGaInbNOPNb/44w9rNf2Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTjDIL1M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69361606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 20:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69361606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTjDIL1M
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b6fc6923f7so27681617b3.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 12:18:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674691; cv=none;
        d=google.com; s=arc-20260327;
        b=bX+8Bg/6G6kIcmo2IChpwSQJsBIjor0B9QVxbyKgG3BuvYB+Phbn82DRI9Npu3JKqD
         vU+I///3guGDsOo5l1qWeL5PyJBUxgTNr2PnN7eTVQOmP6Q+sr40W5uXJkMG/Qi8xZuC
         2HkK+uSfJUsUtEZA9K4TTl0EGgXN/ZLJSzdq03M6+Fu4NhXXPdk1apMlfEOppLW+IrZN
         ok6ZuZEw/K2IYNmDbGK+B+5/zHPo7mvSh/Liy1Lgohb+GUlYNdungvEzUXUeNnaTXo3m
         FSbm5cNWkPsti899HHSKUIXUNqtUZ1ddzXciE7wDjEtt85OAvj61HX2BYcsrpUX8IxUY
         Jzeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5m8JmeIeB/D9jJ3kGYYgqQ4ONuLt2KlFg11ctmTzhA8=;
        fh=DCZ6OnwUaxv2uvmJ/hoWQhVg32Bpoc1s95FkK4w0pNg=;
        b=HSKqBLXAqIWqwvHfoAcTPZp1vu+MEWHaEJhBh5VKm88RKJUBhrFrbqxXMG+Lm76HMw
         vBjBch2BYDqiWcXQiyEX02Jw379U0pruYbrUu3hNPJ/vbGtYtCMVU2mOOqgRwzDSOehN
         WRf6nOICgvB7+nVGgvCe+achxwYUfYdfewmLI6qWwMqUZmpYnQbSRoM+mGHxQ7Ug7zil
         V4cKL+9pjSyRotZq6hfkNE5JXBX7aRrhzXhfNk54IH2vOh9JaU0H2ecAI1I5t8BFQEVH
         DhDHPxu/hMGqgOKZHl+FD5yAR9PByPWl+nmYorb2qkDhYmdy9cDVKe99ojP1XaWfdqR4
         CMPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674691; x=1797279491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5m8JmeIeB/D9jJ3kGYYgqQ4ONuLt2KlFg11ctmTzhA8=;
        b=tTjDIL1MntJugziyXIS9w9TsNdTnBcxs+Ibv47vmSsQa6bJ4Cqnvn8FGfazpjyDIkt
         X0+bKMNxKVsl0/84oqKD0utjjrq6IpNy4jHa1ffmhGZHx9yL2UjUQTtsWHCetr8QvYmW
         K+8pbZjuEB7QvVZFlptduH4T1OSs+/tRi4s7O5i9yiqkJ53WQYBKaz/dQW27V82yZFBg
         axcLpmDm0oKKv/9ZPVj7of0J+BhxAecW5zQpP/dtglyNgm8SGg4mDfOeNczIHne8eNPc
         tZFoJ2Xc3l1suYleIjQQ1QaIH2Nz+Jqn4YdhmZ4ftgr2q14otKscR8jSG982QXuvKk3u
         HEEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674691; x=1797279491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5m8JmeIeB/D9jJ3kGYYgqQ4ONuLt2KlFg11ctmTzhA8=;
        b=cO5uspzq++WVbKNIBH70Zk5hDg2zvuJMhh0GwY2zSbsiRzRUD0YwgwwPCz7m2jS/cv
         gGZ9Yhq+42TgIqeLIn9Pwg0Luw2WhIRhnXR2XypBeQJgbJh5b1pfzMqdXfuJc4h+i4sO
         4VfTsecFGu0nWaJ8I7e9CMYluY2UC5OMabXGK+Q3aZ9iaSAK7WYZQXqpY2tuHNiZF+qU
         XbaWWXYtBUtnu19aPS7W9GilmyvdWXjABmmCqvxVHg6gbz2aacoX+NY+E/WkGlWqTpeq
         k159FxFA92NUCfCL8XddLWUJkRpwtWg09QDdyINKLrJKqs4+3VKh3CZKkGsTf2YDwD0/
         9V9Q==
X-Forwarded-Encrypted: i=1; AL+hErETjb4B5pso83HszWdwRSvzalXg23bGAWJvGBXM2aN8lTpB/4/r0iHn6lWq7Mw0aaWerOxhpY0cFf4vvlHN/Hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsl0gNe+4x4aMwNr7fywsNwcVj3cmS3qJeDH9d+colNbeDPykd
	z/YpTb+KD3D2pN7ugkxr9B9VFUD0GceOBjiipG4cmhX05X0qZxZx42BVK6EUkGcIPTctWUMYt6w
	Zu74Qt45WeUuMbkXHf6k71p0fXfQpx64=
X-Gm-Gg: AZFdTZfhVWEWMjhNk7nBYtQiMgxwHzNY7df/fu0d6XVuUtxVwUC5hxIEIm5UhC9PRZz
	xL1r8H+It0WFBTcy8QVuxameajvBOz1Xh2w4AyPgXfrm4t0wNwEon2DjJCZCp9NZw9e4EEs3WBb
	HoRm+zqOW3sejv2IV9Rf9UGZUDlMPM6SMgTn1j4cXgk+eLtrqRWTomCs76gCvl2OY37tArisS1y
	Xj8qNKt0MOID1wUhyOWWV1XKj1oq0qZlm9dd4K2HncggyRHlAIZxK9yEmWLe2TjHl5yJr95zW/s
	tOgQvjfOzRBTXl+77OdZcke3fmVky6PLFixQzrRH0FSeP6slDfr5pqExoFJfV25cf4Zfg6QAH2Z
	+DUd+jpeMAJYO0sc8uvpd3bbAtT3+aLGRHkYLIsB4L5CP/5KJsKiDj7acNcroeJOZiyDxHRlQSJ
	Eb1lSBNzmHRz+WX9ZP6pU2qh3w+bNmQiHCuziMRdyiYYSNFlDeKgEvAEgMjuFB4mj5v7Z9y+j3t
	3r3vg==
X-Received: by 2002:a05:690c:260f:b0:8b4:c71b:e4d6 with SMTP id
 00721157ae682-8b660d64e7bmr53563867b3.35.1796674691234; Mon, 07 Dec 2026
 12:18:11 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207084959.12852-1-loreferro01@gmail.com>
In-Reply-To: <20261207084959.12852-1-loreferro01@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:17:59 -0500
X-Gm-Features: Aa3M54qzhOGyG9HryPHuUJ6x_WAIPboCmpKrOe3_p9PJ0v1O6vzRwsgKBBiGWEQ
Message-ID: <CABBYNZJcVEfVuhW-58zMv6xSr6kDxYh3S+JGipZTo=dTcqfG6w@mail.gmail.com>
Subject: Re: [PATCH v3] Bluetooth: RFCOMM: Serialize tty unparenting with hci_conn_del_sysfs()
To: Lorenzo Ferrari <loreferro01@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorenzo,

On Mon, Dec 7, 2026 at 3:53=E2=80=AFAM Lorenzo Ferrari <loreferro01@gmail.c=
om> wrote:
>
> An RFCOMM tty device is reparented under the hci_conn device of its peer
> by rfcomm_reparent_device(). When the ACL link goes away,
> hci_conn_del_sysfs() moves the rfcomm tty children of the connection to
> no parent before unregistering it, and nothing serializes that move with
> the unregistration of the tty in rfcomm_dev_destruct():
>
>  - device_del() reads dev->parent once on entry and later calls
>    klist_del(&dev->p->knode_parent) for that parent. If the tty is moved
>    in between, its node is unlinked twice and klist_put() dereferences
>    a NULL klist:
>
>   RFCOMMRELEASEDEV                   HCI Disconnection Complete
>   device_del(tty)
>     parent =3D dev->parent (hci0:1)
>                                      hci_conn_del_sysfs()
>                                        device_move(tty, NULL)
>                                          klist_remove(knode_parent)
>     klist_del(&dev->p->knode_parent)
>       klist_put(): knode_klist() is NULL
>
>   KASAN: null-ptr-deref in range [0x0000000000000058-0x000000000000005f]
>   RIP: 0010:klist_put+0x47/0x160
>   Call Trace:
>    device_del+0x1ee/0xc90
>    device_destroy+0x8a/0xd0
>    tty_unregister_device+0x79/0x1c0
>    rfcomm_dev_destruct+0x11a/0x290
>    rfcomm_dev_ioctl+0x1b1/0x1a00
>
>  - if hci_conn_del_sysfs() finds the tty just before it is deleted, its
>    device_move() then runs on a device that device_del() has removed:
>
>   KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
>   RIP: 0010:kernfs_rename_ns+0x3e/0x980
>   Call Trace:
>    kobject_move+0x126/0x270
>    device_move+0x2ea/0xdc0
>    hci_conn_del_sysfs.cold+0x7e/0x12f
>    hci_conn_del+0x56f/0xeb0
>    hci_conn_hash_flush+0x155/0x1f0
>    hci_dev_close_sync+0x595/0x10a0
>
> Commit 9b851b09b392 ("Bluetooth: hci_sysfs: Fix NULL pointer dereference
> in device_del()") removed the same race for BNEP network devices by
> limiting hci_conn_del_sysfs() to rfcomm ttys again; for the ttys it is
> still there.
>
> Add a lock to hci_sysfs.c that hci_conn_del_sysfs() holds while it moves
> the rfcomm ttys, and hci_conn_detach_child() that detaches a device
> under the same lock. rfcomm_dev_destruct() calls it before
> tty_unregister_device(): either hci_conn_del_sysfs() has already moved
> the tty, or it no longer finds it among the children of the connection,
> and device_del() always runs with no parent. The lock is global and
> innermost, so RFCOMM needs neither to find the controller of the
> connection, which hci_get_route() no longer returns once HCI_UP is
> cleared, nor to take hdev->lock, which is ordered before rfcomm_mutex
> and rfcomm_dev_destruct() can run in krfcommd under rfcomm_mutex.
>
> Reproduced on bluetooth.git (b8897792d795) with a vhci controller: an
> L2CAP connect brings up an ACL link, RFCOMMCREATEDEV creates a tty that
> is reparented under hci0:1, and RFCOMMRELEASEDEV races an HCI
> Disconnection Complete event, HCIDEVDOWN or the removal of the
> controller. With msleep() calls widening the windows in device_del()
> and in hci_conn_del_sysfs(), every run crashes as above in the first
> round. Without any delay, a stress test with four threads creating,
> opening and releasing ttys while the link is repeatedly dropped crashes
> with the first trace within 20 seconds.
>
> With this patch, with and without the delays, 100 rounds of each
> ordering and trigger, rounds with a connected DLC (an emulated RFCOMM
> peer), the syzbot BNEP reproducer and 90 seconds of the stress test
> (about 33000 tty cycles and 2700 link drops) ran with no KASAN, lockdep
> or hung task report, and a KCSAN build reported nothing in the code
> changed here.
>
> Fixes: acea6852f32b ("[BLUETOOTH]: Move children of connection device to =
NULL before connection down.")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>
> ---
> Changes v2 -> v3:
>  - Serialize with a lock in hci_sysfs.c instead of hdev->lock, after the
>    sashiko review of v2: hci_get_route() returns NULL once
>    hci_dev_close_sync() has cleared HCI_UP while the connections are
>    still being deleted, and taking hdev->lock in rfcomm_dev_destruct(),
>    which can run in krfcommd under rfcomm_mutex, inverts the order that
>    commit ac022970e9fb ("Bluetooth: RFCOMM: connect the session socket
>    without rfcomm_mutex") restored for rfcomm_dlc_open().
>  - Leave rfcomm_dev_shutdown() unchanged: concurrent device_move() calls
>    are serialized by device_pm_lock(), only device_del() is not.
>  - Rebased on bluetooth.git b8897792d795.
> Changes v1 -> v2:
>  - Take and release hdev->lock in the same branch (clang context
>    analysis).
>
> v2: https://lore.kernel.org/linux-bluetooth/20261130173508.78016-1-lorefe=
rro01@gmail.com/
> v1: https://lore.kernel.org/linux-bluetooth/20261130103529.65147-1-lorefe=
rro01@gmail.com/
>
> Unrelated to this patch, the same inversion is still taken when the DLC
> of an RFCOMM tty connects: rfcomm_dev_state_change() calls
> rfcomm_reparent_device(), which takes hdev->lock, from krfcommd under
> rfcomm_mutex. With an emulated peer, opening the tty and then sending an
> Encryption Change event makes lockdep report it on b8897792d795:
>
>   -> #2 (&hdev->lock): rfcomm_reparent_device <- rfcomm_dev_state_change
>                        <- rfcomm_run
>   -> #0 (rfcomm_mutex): rfcomm_security_cfm <- hci_encrypt_cfm
>                         <- hci_encrypt_change_evt
>
>  include/net/bluetooth/hci_core.h |  1 +
>  net/bluetooth/hci_sysfs.c        | 23 +++++++++++++++++++++++
>  net/bluetooth/rfcomm/tty.c       | 10 +++++++++-
>  3 files changed, 33 insertions(+), 1 deletion(-)
>
> diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci=
_core.h
> index 7cf63bc0f4..85ac1dff0f 100644
> --- a/include/net/bluetooth/hci_core.h
> +++ b/include/net/bluetooth/hci_core.h
> @@ -1998,6 +1998,7 @@ void hci_init_sysfs(struct hci_dev *hdev);
>  void hci_conn_init_sysfs(struct hci_conn *conn);
>  void hci_conn_add_sysfs(struct hci_conn *conn);
>  void hci_conn_del_sysfs(struct hci_conn *conn);
> +void hci_conn_detach_child(struct device *dev);
>
>  #define SET_HCIDEV_DEV(hdev, pdev) ((hdev)->dev.parent =3D (pdev))
>  #define GET_HCIDEV_DEV(hdev) ((hdev)->dev.parent)
> diff --git a/net/bluetooth/hci_sysfs.c b/net/bluetooth/hci_sysfs.c
> index c2065abf75..71bb61f0df 100644
> --- a/net/bluetooth/hci_sysfs.c
> +++ b/net/bluetooth/hci_sysfs.c
> @@ -34,6 +34,27 @@ static int __match_tty(struct device *dev, const void =
*data)
>         return !strncmp(dev_name(dev), "rfcomm", 6);
>  }
>
> +/* Serializes hci_conn_del_sysfs() moving the rfcomm ttys out of a conne=
ction
> + * with hci_conn_detach_child() detaching one before it is unregistered.
> + */
> +static DEFINE_MUTEX(hci_conn_child_lock);
> +
> +/* Detach @dev from the connection device it was moved under, if any.
> + *
> + * device_del() reads dev->parent once and later unlinks the device from
> + * that parent's klist, and a device_move() concurrent with device_del()=
 acts
> + * on a device that is going away. Callers detach the device with this b=
efore
> + * unregistering it, so that hci_conn_del_sysfs() can't move it meanwhil=
e.
> + */
> +void hci_conn_detach_child(struct device *dev)
> +{
> +       mutex_lock(&hci_conn_child_lock);
> +       if (dev->parent)
> +               device_move(dev, NULL, DPM_ORDER_DEV_LAST);
> +       mutex_unlock(&hci_conn_child_lock);
> +}
> +EXPORT_SYMBOL(hci_conn_detach_child);
> +
>  void hci_conn_init_sysfs(struct hci_conn *conn)
>  {
>         struct hci_dev *hdev =3D conn->hdev;
> @@ -79,6 +100,7 @@ void hci_conn_del_sysfs(struct hci_conn *conn)
>         /* If there are devices using the connection as parent reset it t=
o NULL
>          * before unregistering the device.
>          */
> +       mutex_lock(&hci_conn_child_lock);
>         while (1) {
>                 struct device *dev;
>
> @@ -88,6 +110,7 @@ void hci_conn_del_sysfs(struct hci_conn *conn)
>                 device_move(dev, NULL, DPM_ORDER_DEV_LAST);
>                 put_device(dev);
>         }
> +       mutex_unlock(&hci_conn_child_lock);
>
>         device_unregister(&conn->dev);
>  }
> diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
> index 43a03837e3..166878a66d 100644
> --- a/net/bluetooth/rfcomm/tty.c
> +++ b/net/bluetooth/rfcomm/tty.c
> @@ -89,8 +89,16 @@ static void rfcomm_dev_destruct(struct tty_port *port)
>
>         rfcomm_dlc_put(dlc);
>
> -       if (dev->tty_dev)
> +       if (dev->tty_dev) {
> +               /* hci_conn_del_sysfs() moves the tty out of its connecti=
on when
> +                * the link goes down: detach it serialized with that fir=
st.
> +                * With the last port reference gone and the DLC detached=
 above,
> +                * rfcomm_dev_shutdown() and rfcomm_reparent_device() can=
 no
> +                * longer move it.
> +                */
> +               hci_conn_detach_child(dev->tty_dev);
>                 tty_unregister_device(rfcomm_tty_driver, dev->id);
> +       }
>
>         mutex_lock(&rfcomm_dev_lock);
>         list_del(&dev->list);
> --
> 2.56.1

Sashiko flagged one more problem:

https://sashiko.dev/#/patchset/20261207084959.12852-1-loreferro01%40gmail.c=
om

--=20
Luiz Augusto von Dentz
