Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798570157;
	b=Jksed+uW9xkXei65trei67mEIj70DeofIACErgPhrEAg8QpIHSvUWyTElScrg/1nhiZU
	 TsdmuJipTFPWFXU/vGgtDDp/rubMxK0cdcneYCHWP/NL2ZmLomRevxmjLclwV8yA7/MdT
	 uqwccidi/E5vdkQbiO+XyCRojPR2QiVR5DpaQfETp+vqs7Yixq15zQqjW6tcS6vfvkcH+
	 YJk/TisOuiWGLgEOu8V/XKA82pscdZnS/W3wqWmY5SVVgd5D5QlzeElqRUk1EYUM9ETNZ
	 JcywDs0t8uOS5vfo5NCg7tcKmIDflbzMd7l68QZ+svab2DDRyHC62Okgwg4QPPrNkrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mFLMB0EJzZY0fI81aK/2PliT5hreeaVQ9bBG234t5Fk=;
	b=cVWK0xWsveoE5mVs/+CrKBha/fkaaWBTUyBF64Jx1NeeFIkmcIRf395Rng1Z/iBt4gPr
	 nFdHx8Byn8MZ5hlkSF4DUgZSsNpRL6x1r0PDqgX9BggATHMVc5Tfx+rDFu/7baWmJXl50
	 yskcMR/OV5z1Ymwrz4Sl58Y9vd1On/ZsxIcM2Kaj6tIQdLlKJLFijax+KvA8CB9YorowK
	 DvE8S+B7PtOzzjROB8e+MoKQOuuU03gHwzMKvl1ER8EH99c/SA5A0z+L0DJgFW+YBlEa3
	 rqNZxiMDysgvxXco2K5Ev1bTuc/UbusPUiu8Pb1j1YPxF0eSnSYc3YQJYEtGt+e+Z7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLdrE8WI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB17606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 18:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLdrE8WI
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-6825c5a39edso1887457d50.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:49:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798570156; cv=none;
        d=google.com; s=arc-20260327;
        b=hIoQ0bKXDUGKoXeyXSjubj20bI72Ke3j1DQF0xRz2yT6VJuyPO1i6S6dsb6bgrdRip
         OFKbep23fUk23s2XY8JUIDB5gB1GvXYApczQ6c/nDZxdSYDPgOfZZ1hyE8B8+g/dKtvZ
         PxvBxwKP2A5j5nyrwaTAH6v/WEqcAoTLW6cKJ8mx50bV8/S1Uz//rKVAOJUFMr7BoCZg
         lK/4u7FkEb08jP1TPNIKRBEVf9cxl9VvDQX+xG4Lu/9bietANu3e0+QQA7TzEI6w3iGr
         mHZjD+zjqOHu76kjN8P+6G/+/5RwsugKu76NZXE7U/qFTGfbumNP3dE8CDnwZ4Y2wp7o
         /vcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mFLMB0EJzZY0fI81aK/2PliT5hreeaVQ9bBG234t5Fk=;
        fh=BCDjnP5dpnSImzJtqPUB9bzYgpf/fsGNqolEHNcsJ4w=;
        b=GY3A1S2IpMWBzmfs03hJq3C70+lsVs4nbZimahM3UFvOdFby2YxlqvYz7TIJdSbGkA
         25K82nD0XL5ld7/s9FUMnW2Of0X7+Bev2nFZm3aOUrnUy/TfUY5i2ARp9uF5a98lsH/W
         VZQ/rR0oJvWAc3CgzKgQ5ETgKNtJZUnTFWCTaCab2/T/GRhMg3McYb2PT2wW33bMIBDJ
         gQnPtzIMqpxGdHpcs5J9iS4E81hIBZtArRd7Xh0bXACWCRgUxtZhLXiVLYYfjPU1D+A+
         k2NdtRBHeivfUnBha6KbLTQRF1W2Oc4rE5Y+INn/fHufhUT4AN6ADdPRiF0oIaOyYZXT
         isYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570156; x=1799174956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFLMB0EJzZY0fI81aK/2PliT5hreeaVQ9bBG234t5Fk=;
        b=gLdrE8WIOF1vzpzYGVHViOugA/5TrNFzQ7XbxqQ6VAsV/JA3zJU9cqvd/DIsckiJgU
         89FdjFceygKSmLYXWusNTtRTH5zugZcnYT3ty5D/THdllpKw1Z2KUQc5uFDiizkIDNRe
         1pUnQCAGIEuA0ZRmQSh+Ch933Lc0PWrXuWLQ6il7XLsFSquKXLIS7FSkHdbCzARkav/b
         /baVUO/Z4/8PTwTpV0QWDQsjqwUXIcBTflw5P73WWv+9VqhjNd8uyYOaFp7wsGA+AGg2
         6NQTj6yZEeuzlCCP/ogwLh0mEYcSeKkwL8JUgBEYrFiU72cwtTaukp+g73lQSoK8w2uw
         1D+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570156; x=1799174956;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFLMB0EJzZY0fI81aK/2PliT5hreeaVQ9bBG234t5Fk=;
        b=wGlvfp9LuQPZ4YZiLY9sNDCxW5aEbYpNXJfjtvVRA9Z3e9CA9RkdR46Rfl7uCq3PKz
         ZhRm/CM+IcZ5MCoKCl03GRxiHOZ6vvkGTMcsq0kpjnUKAZrzKtPSIBnKtfTZ+NiGi3Vy
         BasMt9dA1qD2f2ldZQtLMU3b7tE7XydXg2fb0J8jq0OJGUMyZ6clV2gCCMfMR/LIXPiS
         q4HLEvJpVObD7gYlyTe1g0DXwuysC6sE73uIZmk2Vmxy1b6wNjZObT0An+7/tkleYuj8
         9HtOE2T8C5/ZNT6bkuEIIRMUdfpJ3nwra5FY0vbSwv/evy1n5CXI3f5dl687F6j/gCFA
         +v9g==
X-Gm-Message-State: AB4q+uFW/Mc6I6ImdwndRZBxWaNDfrB9IVPlaOw7347yIad7u63RoDEl
	wwDN881l87o2hJDtYVlmBUNpuFhtTydaG/fwj9wtqzlxFwbiEfLmdznCeAwr0oqR686FUn4HbIl
	3VDhi1OJ2DNeynbPpdgFt3SHp7NDUBPX9fw==
X-Gm-Gg: AZFdTZe8a61AfedUsn0oaehvAPBYgv7XJEO/zi1MFVObIMqVZpk2ekMUOQQ1km951nN
	5ZfSjidNs1RzFcGB+Af5exqIDkkElwTCgiiiJsRvkNSZeL5qgV4eoxUKfwGNycfVwTW+8+ocHlZ
	99e6ZqdkZxI4uA43Qupxm3W3/5EdrbIMHfkc/wCgF6uY1LB/+S2U3v8S6JUucuBF0bc05ua7osT
	65SeKg1JimE2WCGF8Xu6WcEcMAxXtztZQPkCBmtRG+IdWcBEUBJmzG+NS3qFzwWQTmQRwl+Igbv
	wraSAVA208ZcQFLwINmBIiAMbyVjh6EFMvEVICLhYIpPwolczroGl47ozrifKvhIeV1KjtCoT3E
	/+QKmLwJNHJxnvFYw7MgSU2bECHqFWLcwRDyhGg2UNnOSzUSO7OKv16+HsMIE35eTT4tyX+3UQ0
	YyDb26VXoiyLIa50VoRxglYYO5pqJhOrTNhijIYv3aLk4WYYscPe12MbnpJjBY7lXJhcNXHbyFc
	Hq0mxk=
X-Received: by 2002:a05:690e:190e:b0:682:109e:8120 with SMTP id
 956f58d0204a3-682109e83e7mr8380099d50.96.1798570155850; Tue, 29 Dec 2026
 10:49:15 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223152040.2451485-1-david@larochette.me>
In-Reply-To: <20261223152040.2451485-1-david@larochette.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 29 Dec 2026 13:49:03 -0500
X-Gm-Features: Aa3M54oZQUi4ypn6jTkDC6bf4CwX_8qOIqBHuP6uxmS8ogVoh8YL2pC8SAeTZEk
Message-ID: <CABBYNZL=6WwnbzWTew4yTNUMZyhfXAvrd3H809_snmNYWpUn4w@mail.gmail.com>
Subject: Re: [PATCH BlueZ] obexd: Add ErrorCode and ErrorMessage to Transfer1
To: David LAROCHETTE <david@larochette.me>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Wed, Dec 23, 2026 at 10:21=E2=80=AFAM David LAROCHETTE <david@larochette=
.me> wrote:
>
> When a transfer fails, org.bluez.obex.Transfer1 only goes to Status "erro=
r":
> the reason (for example the OBEX response "Unsupported Media Type" of a
> phone that refuses the file type) is only written to the obexd log, so a
> client cannot tell the user why the transfer failed.
>
> Keep the error of xfer_complete() and expose it as two optional read-only
> properties: ErrorMessage (text) and ErrorCode (OBEX response code, only w=
hen
> the remote device answered with an error response). They are set before
> Status changes, so a client that sees "error" can read them.
>
> Co-Authored-By: Claude <noreply@anthropic.com>
> Signed-off-by: David LAROCHETTE <david@larochette.me>
> ---
> Context (not part of the commit message):
>
> I am working on KDE Bluedevil's bluedevil-sendfile, which sends files thr=
ough
> org.bluez.obex.ObjectPush1. An Android phone refuses a file named *.kdbx =
with
> "Unsupported Media Type" (it accepts the same bytes named *.txt), and the=
 user
> is told nothing. The silent failure itself is a Bluedevil bug (KDE bug 53=
0814,
> fixed in KDE MR !294). Once Bluedevil reports the failure, it can only sa=
y that
> it failed: the only trace of the reason is the obexd log, since Transfer1=
 exposes
> Status "error" and nothing else.
>
> This patch exposes the error that xfer_complete() already has, so that a =
client
> can show it. ErrorMessage is always set on failure; ErrorCode only when t=
he
> remote device answered with an OBEX error response. Both are set before S=
tatus
> changes, so they can be read on the same PropertiesChanged signal.
>
> Tested with obexd 5.88 on Fedora and a real phone: the refused transfer r=
eports
> ErrorMessage "Unsupported Media Type" and ErrorCode 79 (0x4f); an accepte=
d
> transfer has neither property. Applies cleanly to current master. I am op=
en to
> other names or to a different shape if you prefer.
>
> This patch was prepared with AI assistance (Claude); I reviewed it and te=
sted it
> on real hardware.
>
>  doc/org.bluez.obex.Transfer.rst | 16 ++++++++
>  obexd/client/transfer.c         | 65 ++++++++++++++++++++++++++++++++-
>  2 files changed, 79 insertions(+), 2 deletions(-)
>
> diff --git a/doc/org.bluez.obex.Transfer.rst b/doc/org.bluez.obex.Transfe=
r.rst
> index f053def..5152843 100644
> --- a/doc/org.bluez.obex.Transfer.rst
> +++ b/doc/org.bluez.obex.Transfer.rst
> @@ -77,6 +77,22 @@ object Session [readonly]
>
>  The object path of the session the transfer belongs to.
>
> +byte ErrorCode [readonly, optional]
> +```````````````````````````````````
> +
> +OBEX response code (without the final bit) with which the remote device
> +refused the transfer, for example 0x4f for "Unsupported Media Type".
> +
> +Only present when **Status** is **"error"** and the failure is an error
> +response of the remote device (not a cancellation, a timeout or a discon=
nection).
> +
> +string ErrorMessage [readonly, optional]
> +````````````````````````````````````````
> +
> +Human readable reason of the failure, as logged by obexd.
> +
> +Only present when **Status** is **"error"**. It is set before **Status**=
 changes.

I'd turn the two properties into one so whenever the status changes to
error it would also emit a property changed with byte, string Error.
That said, maybe having the two is duplicated but either way I don't
think it would hurt. However, I'd definitely emit as a single signal
to avoid races.

>  string Name [readonly, optional]
>  ````````````````````````````````
>
> diff --git a/obexd/client/transfer.c b/obexd/client/transfer.c
> index d8ecb60..2a8a40d 100644
> --- a/obexd/client/transfer.c
> +++ b/obexd/client/transfer.c
> @@ -75,6 +75,9 @@ struct obc_transfer {
>         gint64 transferred;
>         gint64 progress;
>         guint progress_id;
> +       gboolean has_error_code;
> +       uint8_t error_code;     /* OBEX response code, if the remote refu=
sed */
> +       char *error_message;
>  };
>
>  static GQuark obc_transfer_error_quark(void)
> @@ -383,6 +386,44 @@ static gboolean get_session(const GDBusPropertyTable=
 *property,
>         return TRUE;
>  }
>
> +static gboolean error_code_exists(const GDBusPropertyTable *property,
> +                                                               void *dat=
a)
> +{
> +       struct obc_transfer *transfer =3D data;
> +
> +       return transfer->has_error_code;
> +}
> +
> +static gboolean get_error_code(const GDBusPropertyTable *property,
> +                                       DBusMessageIter *iter, void *data=
)
> +{
> +       struct obc_transfer *transfer =3D data;
> +
> +       dbus_message_iter_append_basic(iter, DBUS_TYPE_BYTE,
> +                                               &transfer->error_code);
> +
> +       return TRUE;
> +}
> +
> +static gboolean error_message_exists(const GDBusPropertyTable *property,
> +                                                               void *dat=
a)
> +{
> +       struct obc_transfer *transfer =3D data;
> +
> +       return transfer->error_message !=3D NULL;
> +}
> +
> +static gboolean get_error_message(const GDBusPropertyTable *property,
> +                                       DBusMessageIter *iter, void *data=
)
> +{
> +       struct obc_transfer *transfer =3D data;
> +
> +       dbus_message_iter_append_basic(iter, DBUS_TYPE_STRING,
> +                                               &transfer->error_message)=
;
> +
> +       return TRUE;
> +}
> +
>  static const GDBusMethodTable obc_transfer_methods[] =3D {
>         { GDBUS_METHOD("Suspend", NULL, NULL, obc_transfer_suspend) },
>         { GDBUS_METHOD("Resume", NULL, NULL, obc_transfer_resume) },
> @@ -398,6 +439,8 @@ static const GDBusPropertyTable obc_transfer_properti=
es[] =3D {
>         { "Filename", "s", get_filename, NULL, filename_exists },
>         { "Transferred", "t", get_transferred, NULL, transferred_exists }=
,
>         { "Session", "o", get_session },
> +       { "ErrorCode", "y", get_error_code, NULL, error_code_exists },
> +       { "ErrorMessage", "s", get_error_message, NULL, error_message_exi=
sts },
>         { }
>  };
>
> @@ -454,6 +497,7 @@ static void obc_transfer_free(struct obc_transfer *tr=
ansfer)
>         g_free(transfer->filename);
>         g_free(transfer->name);
>         g_free(transfer->type);
> +       g_free(transfer->error_message);
>         g_free(transfer->session);
>         g_free(transfer->path);
>         g_free(transfer);
> @@ -672,10 +716,27 @@ static void xfer_complete(GObex *obex, GError *err,=
 gpointer user_data)
>         if (transfer->status =3D=3D TRANSFER_STATUS_SUSPENDED)
>                 g_obex_resume(transfer->obex);
>
> -       if (err)
> +       if (err) {
> +               /* Publish the reason before the status, so that a client
> +                * that sees "error" can read it at once. */
> +               g_free(transfer->error_message);
> +               transfer->error_message =3D g_strdup(err->message);
> +               g_dbus_emit_property_changed(transfer->conn, transfer->pa=
th,
> +                                       TRANSFER_INTERFACE, "ErrorMessage=
");
> +
> +               transfer->has_error_code =3D err->domain =3D=3D G_OBEX_ER=
ROR &&
> +                                               G_OBEX_PROTO_ERROR(err->c=
ode);
> +               if (transfer->has_error_code) {
> +                       transfer->error_code =3D err->code;
> +                       g_dbus_emit_property_changed(transfer->conn,
> +                                       transfer->path, TRANSFER_INTERFAC=
E,
> +                                       "ErrorCode");
> +               }
> +
>                 transfer_set_status(transfer, TRANSFER_STATUS_ERROR);
> -       else
> +       } else {
>                 transfer_set_status(transfer, TRANSFER_STATUS_COMPLETE);
> +       }
>
>         if (callback =3D=3D NULL)
>                 return;
> --
> 2.56.1
>
>


--=20
Luiz Augusto von Dentz
