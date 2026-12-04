Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796399371;
	b=fILQn89Eo1VM0ggRPxtSctAlP7wAslhliY6mzypM323QqXlqBoUU2qQSioGHCiZy3cuA
	 7DokCrl7lPF4oYif/diANW0xRuLF6f/uaNkM3FDwpXxPLFYlpt1piI4d5/BQsWldYauON
	 514a6pRyRKp1CElRJFgSrKJJjsoSkhgHLjSJRwNHTYQoCCIcNkLWpzWgT8FyCrqOwI/d6
	 7bOYSZls6TmExfsTSC0IZMzA6UDzgdPMLXF6PgA2TVQxK6vrv5G07u2g6nz/D15kpOi+f
	 ux9zyGaG/UhAIn5zlThObfdqEL+bRarPUFwtXoRFHVhBbwPvyiB560HTMZyOGfXsLtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VIP7+r3cbsF7MxFDz1Cd6ZKMxZ1qLZ3YgwhyLa55ObY=;
	b=Q1QxGoRD8Ghz37TdJk5w0Dril4HtVXJslidfS7cbH25+Y6hDaPc8MPzD++GGbGqTHEcd
	 ZCG697M5ysIXgtVYSdH67bb4bhjoqfh2Xf5Tr1kClgeUot9CgUkAhuGz7uyb5KYDFh/oR
	 wxt3iW9dgbGVPGTA53jTzARFvOcWm/077921XCTVOlr6eOdD/t5S/Wn6Gp6gGeq6VI+gV
	 oZfp+r9Rjww8MGhfDBG5raRKuspXSnqUIEDJ0OkmRqruJrV7OkZNiRU3YIseKOYtgJ0zR
	 26o1XRYaSy90mOZCwOUc6icIo7tH5dnR24PL23r4AQJAyFgzOt6ysPfKxC0qbOz7Rkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4WGSLvy;
	arc=fail smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D9B606A32C
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 15:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D9B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4WGSLvy
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4d5e645d1so5785347b3.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 07:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399370; cv=none;
        d=google.com; s=arc-20260327;
        b=XKPEBGnrR+wquSM0NnyUsfF1PIzwu1TZ+PpI0BufKvIgQ0fG2FlMz23V8hrSHO5pm6
         paeoiyI4+yQInKmHkxfRBp9HKsypdkLNu+OkQfV1uHMY3NO2uT015KjQoABqr7aC2412
         /18TIAh8psF8S2ydVp7XmxXtaCWr7uoCj90LjL37WrQdcwBeEb3flHLgZLuP2upfAzHf
         sND8rjXKFPfvR55kQ44luVWVxcGZZObs7SUddtO/qqBKKr8pRhdwRDkaOuAGUaDkfiQB
         liOuuJSvxZajexsI2320mRphbrgj8699yEaxkl5Kk8DVdu5o/SVSWbxHGweX3GEdZZvd
         0QsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VIP7+r3cbsF7MxFDz1Cd6ZKMxZ1qLZ3YgwhyLa55ObY=;
        fh=UChNNgCiTCVDKx+vn6PED5r/jxJ7eZevBi1NrmXtYfA=;
        b=nBaKnJLv8gbZgyjb5PLcsCJKNBgJq+uskcoTIvP5UOomf8FFVcFZmDobUh4FSiQuMh
         v0/sbYGabelYsoZplJW+E9k1DlD+kINXEFWw8UwfEDZ4QCFSFrWB5nUa/44PKFyM9TTT
         aZ8B5k5NMHjAi+eoUS6WNgOla6ze0OoxRnez1j1jQqutFk0allx6KSY/fA1BjNXeUzv+
         kRPoX3O06qlMsbWGRLP7Ut6/ie9cs9tDhxtlOflngPCMXRUxdVeM+30XlcLwx5LpJoWE
         JUraaq9dqeb45k3/SVKJYBElOihR+VxDTo+GBxlT4HADTYsobF4S82ClQpTjKWugQKMG
         WsUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399370; x=1797004170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VIP7+r3cbsF7MxFDz1Cd6ZKMxZ1qLZ3YgwhyLa55ObY=;
        b=A4WGSLvyadwazQXCwsBNhpeGAupV9SzDN2DWEmhqmbdKIgXaY8WuW/fmSXf51yJsT5
         jPUZvi+yOuaL+1UiEfaQmtii5a0Ds44keTThadt6AMaaKOqNMUQW28mVA9C0JJ38gbJy
         CgXyXYVWkXvmeetOON7qZMU532x5/g8yYBdwY8TEQITCEnMxC6se74DtGkUnDCVQhuDm
         PmmEJd76usT48VFJglEGWic1PebS/H/GYXFo90DtP+typxqnqwOk9vo6w0NXreRK84KU
         24QbgJ/WqN+imxyvwTk8Dv0GibIz3UoJ0SjxoZi4jkO1shlgJu/mk+Xe4iiIupqe+BAT
         fouw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399370; x=1797004170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VIP7+r3cbsF7MxFDz1Cd6ZKMxZ1qLZ3YgwhyLa55ObY=;
        b=Qbgdv4miQsQI1CmyfevOT7KpV6cmVU+jGaWFDQKPEzFJhgLD+batSujfLyVn+3B9vt
         WOIq8+jMCMWnOH8fZcVyywlF4xS72/XF9xVx/+jpt8R0qDHK2OW7GgPoaBWT/zFdrZZb
         CZaP0DMk+L3wJUgXaLMwEtkSF0nn3C5LJvUQIo1LL3XiXV/MDhalBXOauFaHYNNvGMBS
         qAk5f0trDafSpUuIwADupz30PLic0GzU3Dte8wub0ugnMOds0zRhaAzy8c+tj+hbj+72
         Z4dKqfb3zpfTHYq8hf2l7dRqAVnuVNf+ZC/N9vG1XjMqDylWWP5uwb2o+tjYnt7W6zYE
         mmlg==
X-Forwarded-Encrypted: i=1; AL+hErFERfh7ES1KXJYMgr47srYBcBAwQ9hmrn/TGrWvZZ7FEMNbNw1Ff4Tv3c+OXgj055gHMbRD3Auhb+oCOCfGGYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRERVzff9BmFSzMSH7bLuEruOI9tSchmq0jmQtKIS//lIb/Er0
	d6gSdlky2QUBlGJrefG4eEheT2rDnV9akp+Yue8QXmvct4Xh+ceXAejYc7aWUZ0WA3ehmS/j8mg
	M/qjt8psCedq0ilUbznYBaXrWq0V5gWY=
X-Gm-Gg: AZFdTZcK5pTBgO4+6SvzxA5Dl4i6s8QyxIXvsuE6mksugl8VQdjbZM4V+Mwg8pL3DBD
	fkyfcwH+Sw5HHyA/K3s0FvvzgP8z+re6NPiALTPzMVPsV5dXaBQ9e6adlvuwPvOllTeyYAHe9En
	U1vCmzJ3YRjnSi+Jtkdd+amoXtCdeqvPQf5jUhhjdmv5rF9hB5o9QSqACZRixXAg6A3trTTLKVR
	/wepNtWHlk6gi4wUNPW3xtJW3gjEDjBKWgmqMgXwkDXOZ6HaIQFXZ4sSxF1b6TBFHdGcFE3GFCU
	61WcG9r1f/jdIlIaWN7G7exXvrmTi4OMtPrkcWpWp3jrtUHZfxvNZIRhfsf+GNQl51aYTCdkBwi
	WHeFYxnd01/7MG/vDPqb0Nic0MFC71SXcuyMaugZHa0u2UdFHWXMh88mQyZvrPSV4PE+EPO/AiE
	uuuClyJHJMhCoay0Jcyd6W/P45HXsDvd05n3YNP+BaHOVHkuZI25DaS2vLrdA=
X-Received: by 2002:a05:690c:79b:b0:8b4:cd96:e2f0 with SMTP id
 00721157ae682-8b659db232emr10389897b3.6.1796399369668; Fri, 04 Dec 2026
 07:49:29 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130173508.78016-1-loreferro01@gmail.com>
In-Reply-To: <20261130173508.78016-1-loreferro01@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 10:49:17 -0500
X-Gm-Features: Aa3M54p6INOwfq0F396TOImtQiDjeKdiLXZwtOPQPTGjc7bqpHGi7ODLBGrZeEc
Message-ID: <CABBYNZLEMCPkJT_6d7NVac9XT_4NuXpjHizfueJQQgMxXYBh4Q@mail.gmail.com>
Subject: Re: [PATCH v2] Bluetooth: RFCOMM: Serialize tty unparenting with hci_conn_del_sysfs()
To: Lorenzo Ferrari <loreferro01@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorenzo,

On Mon, Nov 30, 2026 at 12:36=E2=80=AFPM Lorenzo Ferrari <loreferro01@gmail=
.com> wrote:
>
> An RFCOMM tty device is reparented under the hci_conn device of its peer
> by rfcomm_reparent_device(), which calls device_move() with hdev->lock
> held. When the ACL link goes away, hci_conn_del_sysfs(), also under
> hdev->lock, moves the rfcomm tty children of the connection to no
> parent. Two other paths touch the tty's parent without that lock:
>
>  - rfcomm_dev_shutdown() moves the tty to no parent itself;
>  - rfcomm_dev_destruct() unregisters the tty device. device_del() reads
>    dev->parent once on entry and later calls
>    klist_del(&dev->p->knode_parent) for that parent.
>
> If hci_conn_del_sysfs() moves the tty while device_del() is between
> those two points, the node has already been removed from the parent's
> klist and its klist pointer cleared, and device_del() unlinks it again:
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
>    rfcomm_dev_destruct+0x11a/0x280
>    rfcomm_dev_ioctl+0x1b7/0x1a70
>
> Commit 9b851b09b392 ("Bluetooth: hci_sysfs: Fix NULL pointer dereference
> in device_del()") removed the same race for BNEP network devices by
> limiting hci_conn_del_sysfs() to rfcomm ttys again; for the ttys it is
> still there.
>
> Detach the tty from its parent under hdev->lock, found with the same
> route lookup as rfcomm_reparent_device(), in rfcomm_dev_shutdown() and
> before tty_unregister_device() in rfcomm_dev_destruct(). Every move of
> the tty and its unregistration are then serialized with
> hci_conn_del_sysfs(): either it has already moved the tty, or the tty is
> no longer a child of the connection when it looks for it, and
> device_del() always runs with no parent.
>
> Reproduced on bluetooth.git (77bc0f253ff9) with a vhci controller: an
> L2CAP connect brings up an ACL link, RFCOMMCREATEDEV creates a tty that
> is reparented under hci0:1, and RFCOMMRELEASEDEV races an HCI
> Disconnection Complete event. The window is narrow, so it was widened
> with a 200 ms msleep() in device_del() for rfcomm devices; with it the
> first round crashes as above. With this patch, with and without the
> delay, 100 rounds of each ordering, 100 rounds that also open and close
> the tty (rfcomm_dev_shutdown()) and the syzbot BNEP reproducer ran with
> no KASAN or lockdep report.
> The race was analyzed with the help of an AI
> assistant (Claude); the reproducer and the tests above were run locally.
>
> Fixes: acea6852f32b ("[BLUETOOTH]: Move children of connection device to =
NULL before connection down.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>
> ---
> Changes v1 -> v2:
>  - Take and release hdev->lock in the same branch of
>    rfcomm_dev_unparent(). v1 took and released it conditionally, which
>    the clang context analysis build rejects (reported by bluez.test.bot).
>    No functional change.
>
> v1: https://lore.kernel.org/linux-bluetooth/20261130103529.65147-1-lorefe=
rro01@gmail.com/
>
> This overlaps with "[PATCH v1 16/16] Bluetooth: RFCOMM: Serialize tty
> device reparenting", which was not applied with the rest of the series.
> An RFCOMM-local mutex serializes shutdown with reparent, but the tty is
> also moved by hci_conn_del_sysfs() under hdev->lock and unregistered by
> rfcomm_dev_destruct() with no lock held. Taking hdev->lock, which
> reparent and hci_conn_del_sysfs() already hold, covers all of these
> paths, so this could replace 16/16. I can share the reproducer if useful.
>
>  net/bluetooth/rfcomm/tty.c | 41 ++++++++++++++++++++++++++++++++++----
>  1 file changed, 37 insertions(+), 4 deletions(-)
>
> diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
> index 745cf1e4bb..407ef72364 100644
> --- a/net/bluetooth/rfcomm/tty.c
> +++ b/net/bluetooth/rfcomm/tty.c
> @@ -74,6 +74,39 @@ static void rfcomm_dev_modem_status(struct rfcomm_dlc =
*dlc, u8 v24_sig);
>
>  /* ---- Device functions ---- */
>
> +/* Detach the tty device from the hci_conn device it was reparented unde=
r.
> + *
> + * hci_conn_del_sysfs() moves the rfcomm tty children of a connection th=
at
> + * goes away to no parent, under hdev->lock, and rfcomm_reparent_device(=
)
> + * moves the tty under a connection with the same lock held. Any other m=
ove,
> + * and the unregistration of the tty device, must be serialized with tho=
se:
> + * device_del() reads dev->parent once and later unlinks the device from=
 that
> + * parent's klist, so a concurrent device_move() makes it unlink a node =
that
> + * is no longer on any list.
> + */
> +static void rfcomm_dev_unparent(struct rfcomm_dev *dev)
> +{
> +       struct device *tty_dev =3D READ_ONCE(dev->tty_dev);
> +       struct hci_dev *hdev;
> +
> +       if (!tty_dev)
> +               return;
> +
> +       hdev =3D hci_get_route(&dev->dst, &dev->src, BDADDR_BREDR);
> +       if (hdev) {
> +               hci_dev_lock(hdev);
> +               if (tty_dev->parent)
> +                       device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
> +               hci_dev_unlock(hdev);
> +               hci_dev_put(hdev);
> +       } else if (tty_dev->parent) {
> +               /* The adapter the tty was reparented through is down, so=
 its
> +                * connections are gone and nothing else moves the tty.
> +                */
> +               device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
> +       }
> +}
> +
>  static void rfcomm_dev_destruct(struct tty_port *port)
>  {
>         struct rfcomm_dev *dev =3D container_of(port, struct rfcomm_dev, =
port);
> @@ -89,8 +122,10 @@ static void rfcomm_dev_destruct(struct tty_port *port=
)
>
>         rfcomm_dlc_put(dlc);
>
> -       if (dev->tty_dev)
> +       if (dev->tty_dev) {
> +               rfcomm_dev_unparent(dev);
>                 tty_unregister_device(rfcomm_tty_driver, dev->id);
> +       }
>
>         mutex_lock(&rfcomm_dev_lock);
>         list_del(&dev->list);
> @@ -127,10 +162,8 @@ static bool rfcomm_dev_carrier_raised(struct tty_por=
t *port)
>  static void rfcomm_dev_shutdown(struct tty_port *port)
>  {
>         struct rfcomm_dev *dev =3D container_of(port, struct rfcomm_dev, =
port);
> -       struct device *tty_dev =3D READ_ONCE(dev->tty_dev);
>
> -       if (tty_dev && tty_dev->parent)
> -               device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
> +       rfcomm_dev_unparent(dev);
>
>         /* close the dlc */
>         rfcomm_dlc_close(dev->dlc, 0);
> --
> 2.56.1

Sashiko flagged a couple more problems:

https://sashiko.dev/#/patchset/20261130173508.78016-1-loreferro01%40gmail.c=
om

--=20
Luiz Augusto von Dentz
