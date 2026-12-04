Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399275;
	b=rXzJmq2fRqh+HakF7c8i8h5n5/AQyjd2dh8HHZVcajdgUE1kE1MQWhDwiJMP1Fo/iLgR
	 /K/xdrhcyrmtmCIFR2BYirpSVMB8PNbCpsnFPfJ8GSIGEDmMowpMAFu6FI1z/KwTiq6HA
	 Aq0w9b49MxqrIni/mTlD9OwHNauoedOu1kqHNWT07hyEIRKcQ+uFqg1DGy8fc7XCFizEo
	 qDKVRvOqrH8kVgfcqFcS0NwaM+tjPkGyyiCrC+FQiQUkN8IEgFMGhFJ9r5Luryyv4ghqP
	 UoKjNaQoBYZU2A2FTd/dFlfB32dE/Mh4OjPyKKJBN79tq6W5RH42Dkfou97r8ytEX1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jxVrDE/BcgYs5kLD3AEhwn/u74PnMH3ZIcueRbwU+Wo=;
	b=n5c0zc4uajeSV9qISwt1lFiTKD530sCNPJpgYjyFa9o8ybeOP28UB9jg6k8TL/oVBx3C
	 HZjbIcivszIoIl1vfVno6/UNuHZc4zMEqwl6zyjCUahn3qOjMg+521Qgqnm7aqWf471vN
	 lhzUk31P482KdDd+0HHdFlJ/2ZFb5gd+Z1q++tVhQjLgKuj7sAMVNM3DTIY9JphYbL1Ce
	 LDvVrOKkc9MwqzrNpMFgv92uivju2uHzCqDw+4jpc9fT8I5Eety01cmebgQsWPw+Lfayg
	 E0of1+Jy0VWsx37OF6UzzlGDrhCGJEV4iMhutaVIhcHItuI/vF9bqEoiP0mti8MSMPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS2CFsmr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE56D606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 15:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE56D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS2CFsmr
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4fb5d96b3so16946577b3.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 07:47:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399274; cv=none;
        d=google.com; s=arc-20260327;
        b=E/KJVja+khRpIvc1dscDL5y+Su+1lj5oT/iO9vn+VhMO0HjEMHQ30+B8JljdKivTjR
         ukKCiLFdyJ5kc5q7/kkDWy4u+LueN17tHgAf4aQy+aVczXwZo2KK12pWO8xOVagjfJlx
         KUY5VQldF+glzRe2s8jO+T6m3/9zA9kHuje4/20GFj27k7yDzCOmvmWkbmx9Nc12YbJj
         SQW1Ryh5F2EV042x/pzPAQxhrNQVrsPBpUahfLGf0RhK9yDq8HE79OlpYMX0iil3HBNg
         FBuPAquCdBPtTtqf/1amaPJatgIeUHvKB/wl4VzVrBJti79ZNtyHoi/LVd+G3Xhzu810
         lpjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jxVrDE/BcgYs5kLD3AEhwn/u74PnMH3ZIcueRbwU+Wo=;
        fh=RUjT0VdUhPSzRTHcEII9MPhESBiIKJVi41Woe6ASscw=;
        b=ifSOLUGLXZpCp+BVnqwPIZI6q6alUehuR+IIIhAC5QxJ6A+7vTyuAhSSSsvDmQNJvo
         eXX+jtUtNek9bIeTrZqMFozsEDIXzR+hegmDn6KiRtrk664ybJJhErlwmWjLKwFZvrmG
         ursYbQlO9gzR0LG2Kg3Y270Weci6UR0+keUa0fVd2xrWCJpmw0YN46wy2ifCqvsEEpbU
         NVn332DNFiyVU5tsS5v+yhVTGO+noFP7tbWxQiKYDvx30IJAOGmY+vcubG53jNjmvFZX
         SGwxnuRjLDaVo1lrwzMIoyjW5lpF/I5NN2uPyPUiGbwCNLBJlEItRXZM2L+KcMl7uQWz
         PyTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399274; x=1797004074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxVrDE/BcgYs5kLD3AEhwn/u74PnMH3ZIcueRbwU+Wo=;
        b=aS2CFsmr2+81kELv5z1e68RwBgF3bmt96Geh/359PTUR57FJ2jB/gmzKPLvbtCgEel
         U/piD65SD0w4Cw4zJBgco78pO96eIVeeS20uy+hRRck9PexCcfeKsSMHuX55Rg6cslzA
         3yFHT7V5tXIqbezuIEZqODV8+UhlVwviA8HbwW/1WPYB8lWLjagcTGMXoIkxuS/cVnN8
         Agq/ZbyJiBTJnHAJv7nklwtotwMF5wdDA6EsUBVnTljskZ3Ej9l5wLKE98h9TqNEAajc
         f41KlVrpzG40G2gfWWhw5vm6ITfIAsOUW0Jde+8u8mrhd8Q+x1uch5Xz63ThUtaqrjh1
         1Piw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399274; x=1797004074;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxVrDE/BcgYs5kLD3AEhwn/u74PnMH3ZIcueRbwU+Wo=;
        b=Wr6PplnoAsXpk8JbF6vCCVN3nw9VjTFJcqr8FbbK5EYfcFX873osymOrX0BqMHQBhc
         f/3cmoSU8Q3sDSdPwsrLI1KU1GxYOomyw9P/owKfVbYeKGare3QHH2La3f5PC9dZ5dZj
         LhWGJ42rKb/t/nZOk6PGkfCozdt3tsSf0VBJtzNux054F2jsy1XstwAC2EelubOlfMkO
         qyoSrCB5XND8faLnb0ZlsAJpcIp5YxdgaBxunDvT+veP+LAUo3pmI1rmGqg8yqDlpZFr
         aWENmVY+4vmwni26+rAkqIz0ylV+Dl4tCH+ef652eX21RLjqtNP73QTa48OjZyAhkB+4
         Maxg==
X-Forwarded-Encrypted: i=1; AL+hErFSGBZVuDz8Q91Ny+5xUAHnj08CUe3Pd4hysOHRXbt3Z3aBiQkf2Zon2m34UXhrZ/2F6qEcCsDtratkyg5uGsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uERRpYdP50IW34/mua5YjruknOW0To8IZwMPqsv6eGalBJZAAZa
	CK2ZK0Z4e20iX8iyfxzKFuEPGMdjUoADM16A5SBKbDjdgsTSMI16Tnj0EqErPEXJwhdQOTDtQb/
	C57XYow6MM7WolTAPh+IPoHNzUdpGOZ0avJ9qXZk=
X-Gm-Gg: AZFdTZeJdpD6Rc74nLoOofIMnFpGZADnhRoPUGWYepX6LbsliTcD53odCFtZVXCS1ZI
	xamlV+iEHUA0OpWRqIh+/7wINGybaVZnVfkwSLfshVOgaBj8BNTIJgU2bTu+CXjoTyrkluMw2cX
	KJhYsUKzCoOlez3T973nX8JisKfrywD+8Oc8NQ6VEkRWKv/S78e1FuQiD6IQv4IqEi8Zo2iahpT
	XvpJW4Q0mmF4+io/vDdO1z+bCifv5LI1rsuMp2TfVCTDqc/k6QwCbHs5qhd8j+aSz1fVA1c/1oa
	wrJSbv7hpsEzorNMnFEyzDv/ebbPsG5q6QPTVdU3KrNylO3d/GRwXclgWNNw8OSAXDsxxw1qBTB
	9hHyTtcJyXulNFjdqX0RZlp6VQ8am6k7G6PmuBbU2symlnpe2bkn2kznwY8/shbadakVr2LmMsf
	gHgncoP3BvJgNYkY49cmDnMuF2JnN5xBYqlo1vrkOv8myjwQlLART7BdFfpE4=
X-Received: by 2002:a05:690c:6e86:b0:8b5:5ac6:46ef with SMTP id
 00721157ae682-8b5f63635d5mr27254587b3.34.1796399273660; Fri, 04 Dec 2026
 07:47:53 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130221722.530577-1-deaner92.ref@yahoo.com> <20261130221722.530577-1-deaner92@yahoo.com>
In-Reply-To: <20261130221722.530577-1-deaner92@yahoo.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 10:47:40 -0500
X-Gm-Features: Aa3M54rYwEa0wXg6H2oWuKmAZt7zP341bp4NSbn7AgRE54nsOVMD5e9QbgPC4ps
Message-ID: <CABBYNZKvxQxWrwFDS413PDxR1MLP-QdpCi_CUBwoBd9WA6EFkQ@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: hci_event: Ignore Authentication Complete for
 non-ACL links
To: Jeremy Dean Clifton <deaner92@yahoo.com>
Cc: marcel@holtmann.org, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jeremy,

On Mon, Nov 30, 2026 at 5:19=E2=80=AFPM Jeremy Dean Clifton <deaner92@yahoo=
.com> wrote:
>
> Authentication Complete is only defined for BR/EDR (ACL) links, but
> hci_auth_complete_evt() looks the connection up by handle and does not
> check its type. If a controller sends the event with the handle of an
> LE link, the ACL completion code runs on the LE link.
>
> For an ACL link still in BT_CONFIG, that code drops the reference
> hci_conn_complete_evt() took when setup started. An LE link in
> BT_CONFIG never took that reference; the one that keeps it alive
> during setup belongs to the remote features request started by
> hci_le_read_remote_features() and is dropped by
> le_read_features_complete(). The event therefore drops a reference the
> LE link does not have, and refcnt stays one below the number of
> holders. If it reaches zero early, disc_work is queued, and once the
> last holder drops its reference, whether le_read_features_complete()
> or another user such as an L2CAP channel added by __l2cap_chan_add(),
> refcnt goes to -1 and hci_conn_timeout() warns:
>
>   WARNING: net/bluetooth/hci_conn.c:631 at hci_conn_timeout+0x16a/0x230
>   Workqueue: hci0 hci_conn_timeout
>
> Before commit a106e50be74b ("Bluetooth: HCI: Add support for LL
> Extended Feature Set"), the LE reference was dropped by the LE Read
> Remote Features command status and completion handlers, and only while
> the link was still in BT_CONFIG, which this event had already cleared,
> so the extra drop did not make refcnt negative. That commit moved the
> drop to le_read_features_complete(), which drops it unconditionally.
>
> A controller that follows the specification never sends this event
> for an LE handle, but the kernel should not corrupt its own state when
> one does. Ignore the event for any link type other than ACL before it
> changes the connection's state or references. ACL handling is
> unchanged.
>
> Tested on arm64 under QEMU with the syzbot C reproducer on
> bluetooth-next, with a temporary WARN in hci_conn_drop() when refcnt
> goes negative. Without this patch it fired within the first second
> (337 times, all on an LE link with handle 0 in BT_CONFIG); with it, it
> did not fire in 300 seconds, and the ignored events were logged. The
> reproducer sends the event every few milliseconds, and each
> hci_conn_hold() cancels disc_work, so the hci_conn_timeout() warning
> itself was not seen locally.
>
> Fixes: a106e50be74b ("Bluetooth: HCI: Add support for LL Extended Feature=
 Set")
> Reported-by: syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dfc4b5b2477d4ca272907
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Jeremy Dean Clifton <deaner92@yahoo.com>
> ---
>  net/bluetooth/hci_event.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> index a9b6a6ccaa03..55aa714c4d39 100644
> --- a/net/bluetooth/hci_event.c
> +++ b/net/bluetooth/hci_event.c
> @@ -3684,6 +3684,17 @@ static void hci_auth_complete_evt(struct hci_dev *=
hdev, void *data,
>         if (!conn)
>                 goto unlock;
>
> +       /* Authentication Complete is only defined for BR/EDR links. An L=
E
> +        * link in BT_CONFIG has not taken the reference that the BT_CONF=
IG
> +        * branch below drops, so letting a misbehaving controller report=
 it
> +        * for an LE handle makes conn->refcnt go negative.
> +        */
> +       if (conn->type !=3D ACL_LINK) {
> +               bt_dev_err_ratelimited(hdev, "Ignoring Authentication Com=
plete for non-ACL handle 0x%4.4x",
> +                                      __le16_to_cpu(ev->handle));

Bluetooth code shall still be within 80 columns.

> +               goto unlock;
> +       }
> +
>         if (!ev->status) {
>                 clear_bit(HCI_CONN_AUTH_FAILURE, conn->flags);
>                 set_bit(HCI_CONN_AUTH, conn->flags);
> --
> 2.43.0

Netdev sashiko flagged that there are a couple more places where the
same logic shall be applied:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130221722.530577-1=
-deaner92%40yahoo.com


--=20
Luiz Augusto von Dentz
