Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448797;
	b=rngj97GtLjBWRp+fVGrqlGg5FDd5Kexu+7DCoP7mhXTjJfgOhIIreEOtxtZJcvj+Z+ed
	 ArwL+zgPJldxfHl/vqatn4i8bsbI5IDoYX6FuyiiB61mrqJrBfdr0KatmOga0x5OIdav0
	 6TxxPXEIS+QR8PGzSishyXosjRt7wU/gABtBDM9a23XQEaadmKjeob/0DmwkOzhZbL3cA
	 GVl922w83murSBNIKwATWHsc23mNatQKeMd3hSg2U40VaftFL2oNVWDnZVxoDTeVDOBGx
	 Z1msCsRackfQw3qkyMHQMyNFY05teW8hxur6PHetGDr9k48zOPim4Lq8VoZtUUVGJlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cXxVQQMZ4TJTZXdnRP8gDB2NZDUPnlc9lO5iEIxwUJc=;
	b=17ANyj0hlM22XjmKLMSE7heQGSI+R0jW0MRIuENEYo56HkS7D/DU7WMoum6UgR9vfAV+
	 g5+sF96TuI9+qbMJkIQsr0yO3pwrLkDYt+FafJ+sTMgie35gQu0hYhdjNNd1pyznnNs+q
	 iZkzaYIP3d9dANPXwcTsZAdH3dbtKF4Q+kSUoDWMZVYSHKvC5WnYmhSz1CgrEjrYNDWlp
	 LEYDObT3mlfLDQtRXe7Ya6FfRSDkbxwfEwoCdDGPr8YaDQpqkVB+nEW0RClKtjsRomgvN
	 zQwaDlC2zWDY3sFrpcx/mcsRc/PTCydO/4F7gRq+hK1Kq0guXT17UkG96zb5yf7GjFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmLPdpMU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37B9606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmLPdpMU
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d4c564dcb7so260911a12.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 01:06:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448795; cv=none;
        d=google.com; s=arc-20260327;
        b=j0W0GbAmFAwMUlxhfgMCepNUHK+SLpnfl/5OMoGNExOVZYY16SWfg/DTezu27zbZdP
         sVhdAa5ORvyMwPt9g8eJGxteTerCZoTsNzA1q8JtNStB7iawt6i5EKsxcpkovMNeHT/o
         HSeR3iwIdX9Gf85uSt/SgPVBsOTnaphuJkkrGUc9X2C2TDXk2ONhkUUGyMThsIokUYjK
         I9QRZhdY758l9FESjEdBLYRLdleSpTeFDw8GRofqY/ERzgWMZOVcNViH0GIjhLvWmfoV
         qODuu/VicEykykSXbRudUtJgk7OYzlEwVKxjVO4OlK138y59pJVgjZU9e+/EaFG5nMMs
         aY1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cXxVQQMZ4TJTZXdnRP8gDB2NZDUPnlc9lO5iEIxwUJc=;
        fh=v4Z3N2Htbr8NtGqMLkQjkIE/EbeUcf6lhEWEAm07n3g=;
        b=nCbVmIpSv2h3ZWMMe8WCg3sYNrHKzU9XgDMKmne8mXkZdU3DxvG+tfVyXcsGG/jOiH
         BGd3QvhYdDJ4sokGUxTmmlGEG+zJM+8fB9OLBWMfPZs5jdDsphhYESJD42gRFl0pAIAS
         7HU7T/8db6JHz1Bkt7g6NN6VV5sXQETaZC5Q3oGqMqv5cpAANfBYOY5mFYRbeWFV1Wod
         Q9mDh2NL8TT455xERRtjmqdz6uMBzT9NvweyOQEfRHFy+XWsBUzcKQIbF/u8tPh0nFfR
         R35xoftWKA00LpfqJnqF0T199qla3yul6oT/XHWrFaKSEyXqwwYm/LXNDXRAi1gb7B3e
         7K+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448795; x=1799053595; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cXxVQQMZ4TJTZXdnRP8gDB2NZDUPnlc9lO5iEIxwUJc=;
        b=MmLPdpMUvwr3ZpY1Qq0qUbkcmC9A8YGmxTm8eBTHfsuaC7ot37R3g+6IZIB/yjG9rV
         ZAceG58zEBUn940mTRZH4pId7Ij67o2Alx3s0LectJghRq7aHPDCkd9e6eL7x0XERFEw
         4Vai5r5Fu1guHJ0VDmrTpmJZ1XrIbAnjrofydfqlPon7WYxKC5dvoMDmbxSTuPjUuIj2
         dbgaWBptoBZC1DKgOUcH7YjL0EOse0hEe+c5YX3VsivEJ2qko8+C5koLpZF/337KClpz
         1zb6x9Ixl6tRXI3NFdZll+8KS1Ej8foMuNY3SRPf2z9hrxoldH4ViT7mwc3j1nXiSffT
         jL6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448795; x=1799053595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXxVQQMZ4TJTZXdnRP8gDB2NZDUPnlc9lO5iEIxwUJc=;
        b=PnJaIy8p7wNlB07ZJhRIVVynaHCCT/wAwaMvEdG7XKHnU8J2ZjHQca31wY4PW+xwnW
         YfFCng/T5rTrN8MyW6+JhiHEVulmccHy+6Vxq5d7p2YXIG1MEVumIyXqKiq1C2Lbqh7O
         bXWvm+gfXF1wjhFnvGZUtfd+Cwkfmnf+yXiFnLyPxzkmBnUkv9hScZrY3CbtLLodS6zP
         qe1LLHDcs3G6pzhYw28sIoynfp1rvt5W4Tag8lHnc1Apz/JhsADfyQ5aLy8SjD7bGKZE
         W+sT8sLGSxgT3aHXwj68kWfoHrBse6Rprr+ZVOB6X2DpzR2GI9ZsVrWAIQydnDH8dS+r
         hT6g==
X-Gm-Message-State: AB4q+uFyHW5E1TR9VzPxuIBUv+HJ4LrGWApCjzwV/a0oLMRXHrWKnc5U
	gr5KCs1qhGm+aYu3uGF/s9cLId7BL+0/Ey7SPIFJsLrJni4IappHybzkLyD4DZdM1kfWo8lVH9j
	zG+snFCN4ie5zbGN/UswJs/LRcHzyMjhA5CcJmZ0=
X-Gm-Gg: AZFdTZcugtctRxC4sajmtqygPO/G24quhP8iC9gsUvztNZ8XzJnEBk72Lp8u7/6yk6c
	QGr6DmKkrP8iXrtUzdGRyRsCMvvT+YzdKNkJIQZyPxCGV/6OSo7R040pcZTLiGjfMvPIPFfmi10
	PX5WaItciz/FwyS1Rjp8eubkBeEKKt0WTT9GmEsNaATB0Aa1qmr31sKcC/qV6taFySa7LMrsL3L
	yiKYLXbjEhFnEg7tnv2Knhy33BfPjqyq0YQC975zbrJmakptXCAoo+L8hVS0+pBOe04g/YDV8g4
	s7ZIYCUHa8/EscDaIItWpW2a4m7rwXrvF8W2R241L+KE65jMlqJ1U/g2Glhmxov0+kHQuEJrI6A
	rs6BobLZeGbfwjqwti18tcmBGLCMkcJzU0Jxmp8iLY+IC7UjEdul5xBG5tsfF6tJ9GKLU5FAzFm
	RxOrDAI21mJBg1xVc=
X-Received: by 2002:a05:6402:4601:20b0:6d3:1fac:86e9 with SMTP id
 4fb4d7f45d1cf-6d31fac8db4mr10731169a12.2.1798448794911; Mon, 28 Dec 2026
 01:06:34 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226090907.2693458-1-rolandschober1968@gmail.com> <CABBYNZLocor2W-hBHrJEZn7Bx2MK3wBSemm7NEa1X6GZuEox8Q@mail.gmail.com>
In-Reply-To: <CABBYNZLocor2W-hBHrJEZn7Bx2MK3wBSemm7NEa1X6GZuEox8Q@mail.gmail.com>
From: Roland Schober <rolandschober1968@gmail.com>
Date: Mon, 28 Dec 2026 10:06:22 +0100
X-Gm-Features: Aa3M54qhqiOinYk8puaHoyqeaJV3nLsAC7HUu-JTUYlQCFjCYQenstta_JDhsSg
Message-ID: <CAC3RtN-QFLnac8UW_CCrX0PpwnY2cGywv_gtrJjxDKxpp4t1aA@mail.gmail.com>
Subject: Re: [PATCH v2] Bluetooth: hci_sync: Fix missing random address of set 0x00
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luiz,

READ_ONCE does not fit here, the address is a bdaddr_t of six octets.
I agree with the second point: the comparisons run on the cmd_sync
thread only, and the handlers record the address for a command which
that thread waits for. The lock came from a Sashiko finding on v1; the
other comparisons with hdev->random_addr in hci_sync.c do not take it
either.

v4 drops the helper and compares directly, as v1 did:

https://lore.kernel.org/linux-bluetooth/20261228081652.294075-1-rolandschob=
er1968@gmail.com/

Sashiko reports the unlocked comparisons again on v4. The two cases it
names are a command from a raw HCI socket (CAP_NET_RAW), such as a
reset, and a Command Complete which arrives after cmd_sync gave up on
its command. Both exist on master for hdev->random_addr as well.

v3 is the same patch with the comparisons under hdev->lock:

https://lore.kernel.org/linux-bluetooth/20261226115635.2872663-1-rolandscho=
ber1968@gmail.com/

Am So., 27. Dez. 2026 um 20:47 Uhr schrieb Luiz Augusto von Dentz
<luiz.dentz@gmail.com>:
>
> Hi Roland,
>
> On Sat, Dec 26, 2026 at 4:09=E2=80=AFAM Roland Schober
> <rolandschober1968@gmail.com> wrote:
> >
> > Advertising instance 0x00 has no adv_info, so the random address of its
> > advertising set is compared with hdev->random_addr, and LE Set Advertis=
ing
> > Set Random Address is skipped when the two are equal. hdev->random_addr
> > is the address last set with LE Set Random Address, though, which scann=
ing
> > and initiating use and which is set at power on when the static address=
 is
> > the own address. It tells nothing about the set: when the wanted addres=
s
> > is already there, the set never gets it.
> >
> > The controller then refuses to enable the set, as it has to for a set
> > with a random own address and no random address (Core, Vol 4, Part E,
> > 7.8.56):
> >
> >   < HCI Command: LE Set Extended Advertising Enable (0x08|0x0039)
> >   > HCI Event: Command Complete (0x0e)
> >         Status: Invalid HCI Command Parameters (0x12)
> >
> >   Bluetooth: hci0: Opcode 0x2039 failed: -22
> >
> > Set Advertising answers success without the advertising setting in that
> > case. It happens at the first connectable Set Advertising after power o=
n
> > with a static address. Directed advertising has the same comparison,
> > after it removed set 0x00 and updated the random address.
> >
> > Track the address of set 0x00 in a field of its own, which is cleared
> > when the set is removed, and compare with that one. Send LE Set Random
> > Address for instance 0x00 only when the address differs, and use the ne=
w
> > field for the responder address of a connection through set 0x00.
> >
> > Fixes: a73c046a2869 ("Bluetooth: Implement Set ADV set random address")
> > Assisted-by: Claude:claude-fable-5-2
> > Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
> > ---
> > Changes in v2, for the two findings of the Sashiko review on v1:
> > - hci_cc_reset() clears hdev->adv_random_addr: a reset removes the
> >   advertising sets, also while the controller stays up (DUT mode).
> > - The comparisons in hci_sync.c take hdev->lock, which the command
> >   complete handlers hold when they record the addresses. The clear in
> >   hci_dev_close_sync() is under the lock as well.
> >
> > v1: https://lore.kernel.org/linux-bluetooth/20261225212835.2335803-1-ro=
landschober1968@gmail.com/
> >
> >  include/net/bluetooth/hci_core.h |  1 +
> >  net/bluetooth/hci_event.c        | 25 +++++++++++++++-----
> >  net/bluetooth/hci_sync.c         | 40 ++++++++++++++++++++++++++------
> >  3 files changed, 53 insertions(+), 13 deletions(-)
> >
> > diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/h=
ci_core.h
> > index c3acafaaeb7f..6fa74dd37690 100644
> > --- a/include/net/bluetooth/hci_core.h
> > +++ b/include/net/bluetooth/hci_core.h
> > @@ -365,6 +365,7 @@ struct hci_dev {
> >         bdaddr_t        setup_addr;
> >         bdaddr_t        public_addr;
> >         bdaddr_t        random_addr;
> > +       bdaddr_t        adv_random_addr;
> >         bdaddr_t        static_addr;
> >         __u8            adv_addr_type;
> >         __u8            dev_name[HCI_MAX_NAME_LENGTH];
> > diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> > index 31cbb4031b91..d8e889a75a04 100644
> > --- a/net/bluetooth/hci_event.c
> > +++ b/net/bluetooth/hci_event.c
> > @@ -300,6 +300,8 @@ static u8 hci_cc_reset(struct hci_dev *hdev, void *=
data, struct sk_buff *skb)
> >         hci_dev_lock(hdev);
> >         hci_bdaddr_list_clear(&hdev->le_accept_list);
> >         hci_bdaddr_list_clear(&hdev->le_resolv_list);
> > +       /* The reset removed the advertising sets */
> > +       bacpy(&hdev->adv_random_addr, BDADDR_ANY);
> >         hci_dev_unlock(hdev);
> >
> >         return rp->status;
> > @@ -1489,15 +1491,20 @@ static u8 hci_cc_le_set_adv_set_random_addr(str=
uct hci_dev *hdev, void *data,
> >                 return rp->status;
> >
> >         cp =3D hci_sent_cmd_data(hdev, HCI_OP_LE_SET_ADV_SET_RAND_ADDR)=
;
> > -       /* Update only in case the adv instance since handle 0x00 shall=
 be using
> > -        * HCI_OP_LE_SET_RANDOM_ADDR since that allows both extended an=
d
> > -        * non-extended adverting.
> > -        */
> > -       if (!cp || !cp->handle)
> > +       if (!cp)
> >                 return rp->status;
> >
> >         hci_dev_lock(hdev);
> >
> > +       /* Set 0x00 has no adv_info of its own: an instance which uses =
it is
> > +        * recorded by hci_set_adv_set_random_addr_sync().
> > +        */
> > +       if (!cp->handle) {
> > +               bacpy(&hdev->adv_random_addr, &cp->bdaddr);
> > +               hci_dev_unlock(hdev);
> > +               return rp->status;
> > +       }
> > +
> >         adv =3D hci_find_adv_instance(hdev, cp->handle);
> >         if (adv) {
> >                 bacpy(&adv->random_addr, &cp->bdaddr);
> > @@ -1532,6 +1539,10 @@ static u8 hci_cc_le_remove_adv_set(struct hci_de=
v *hdev, void *data,
> >
> >         hci_dev_lock(hdev);
> >
> > +       /* A removed set loses its random address */
> > +       if (!*instance)
> > +               bacpy(&hdev->adv_random_addr, BDADDR_ANY);
> > +
> >         err =3D hci_remove_adv_instance(hdev, *instance);
> >         if (!err)
> >                 mgmt_advertising_removed(hci_skb_sk(hdev->sent_cmd), hd=
ev,
> > @@ -1559,6 +1570,8 @@ static u8 hci_cc_le_clear_adv_sets(struct hci_dev=
 *hdev, void *data,
> >
> >         hci_dev_lock(hdev);
> >
> > +       bacpy(&hdev->adv_random_addr, BDADDR_ANY);
> > +
> >         list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
> >                 u8 instance =3D adv->instance;
> >
> > @@ -6784,7 +6797,7 @@ static void hci_le_ext_adv_term_evt(struct hci_de=
v *hdev, void *data,
> >                 if (adv)
> >                         bacpy(&conn->resp_addr, &adv->random_addr);
> >                 else if (!ev->handle)
> > -                       bacpy(&conn->resp_addr, &hdev->random_addr);
> > +                       bacpy(&conn->resp_addr, &hdev->adv_random_addr)=
;
> >         }
> >
> >  unlock:
> > diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> > index 1213df28abd8..04ce739b3218 100644
> > --- a/net/bluetooth/hci_sync.c
> > +++ b/net/bluetooth/hci_sync.c
> > @@ -1279,6 +1279,21 @@ static int hci_disable_ext_adv_instance_sync(str=
uct hci_dev *hdev, u8 instance)
> >                                      size, data, HCI_CMD_TIMEOUT);
> >  }
> >
> > +/* The command complete handlers record the random addresses in hdev w=
ith
> > + * hdev->lock held.
> > + */
> > +static bool hci_random_addr_recorded(struct hci_dev *hdev, bdaddr_t *r=
ecorded,
> > +                                    bdaddr_t *random_addr)
> > +{
> > +       bool equal;
> > +
> > +       hci_dev_lock(hdev);
> > +       equal =3D !bacmp(recorded, random_addr);
> > +       hci_dev_unlock(hdev);
> > +
> > +       return equal;
> > +}
>
> Perhaps using READ_ONCE would be better if it is a single variable we
> need to compare, also perhaps this is a false positive because the
> likes of hci_set_random_addr_sync can only be called from the
> cmd_sync, so there should be any concurrent thread attempting to
> modify the address.
>
> >  static int hci_set_adv_set_random_addr_sync(struct hci_dev *hdev, u8 i=
nstance,
> >                                             bdaddr_t *random_addr)
> >  {
> > @@ -1289,13 +1304,16 @@ static int hci_set_adv_set_random_addr_sync(str=
uct hci_dev *hdev, u8 instance,
> >
> >         if (!instance) {
> >                 /* Instance 0x00 doesn't have an adv_info, instead it u=
ses
> > -                * hdev->random_addr to track its address so whenever i=
t needs
> > -                * to be updated this also set the random address since
> > +                * hdev->adv_random_addr to track the address of its se=
t. Keep
> > +                * the random address of the controller the same, since
> >                  * hdev->random_addr is shared with scan state machine.
> >                  */
> > -               err =3D hci_set_random_addr_sync(hdev, random_addr);
> > -               if (err)
> > -                       return err;
> > +               if (!hci_random_addr_recorded(hdev, &hdev->random_addr,
> > +                                             random_addr)) {
> > +                       err =3D hci_set_random_addr_sync(hdev, random_a=
ddr);
> > +                       if (err)
> > +                               return err;
> > +               }
> >         } else {
> >                 hci_dev_lock(hdev);
> >                 adv =3D hci_find_adv_instance(hdev, instance);
> > @@ -1641,7 +1659,13 @@ int hci_setup_ext_adv_instance_sync(struct hci_d=
ev *hdev, u8 instance)
> >                         }
> >                         hci_dev_unlock(hdev);
> >                 } else {
> > -                       if (!bacmp(&random_addr, &hdev->random_addr))
> > +                       /* hdev->random_addr doesn't tell: the address =
may have
> > +                        * been set with LE Set Random Address only, wh=
ich
> > +                        * leaves the set without one.
> > +                        */
> > +                       if (hci_random_addr_recorded(hdev,
> > +                                                    &hdev->adv_random_=
addr,
> > +                                                    &random_addr))
> >                                 return 0;
> >                 }
> >
> > @@ -6396,6 +6420,7 @@ int hci_dev_close_sync(struct hci_dev *hdev)
> >         memset(hdev->dev_class, 0, sizeof(hdev->dev_class));
> >         bacpy(&hdev->random_addr, BDADDR_ANY);
> >         hci_dev_lock(hdev);
> > +       bacpy(&hdev->adv_random_addr, BDADDR_ANY);
> >         hci_codec_list_clear(&hdev->local_codecs);
> >         hci_dev_unlock(hdev);
> >
> > @@ -7474,7 +7499,8 @@ static int hci_le_ext_directed_advertising_sync(s=
truct hci_dev *hdev,
> >         /* Check if random address need to be updated */
> >         if (own_addr_type =3D=3D ADDR_LE_DEV_RANDOM &&
> >             bacmp(&random_addr, BDADDR_ANY) &&
> > -           bacmp(&random_addr, &hdev->random_addr)) {
> > +           !hci_random_addr_recorded(hdev, &hdev->adv_random_addr,
> > +                                     &random_addr)) {
> >                 err =3D hci_set_adv_set_random_addr_sync(hdev, 0x00,
> >                                                        &random_addr);
> >                 if (err)
> > --
> > 2.47.3
> >
> >
>
>
> --
> Luiz Augusto von Dentz
