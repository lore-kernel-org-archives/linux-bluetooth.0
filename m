Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798400849;
	b=ieCF3NNBwkvc1UkGW8Kj/tEuiWp5BVK2i3yXOdyFSE7uSWzsRg1QVP5Gg1J9uOyeSYfu
	 MBc5n7XJWo++A/deKFyAjnlUhQxrUeGX4VTsNWFl7SOolhU219FePzKAvDqAv6ehLcHYz
	 rBc2xRVaNXj8WtapO4YTltYBKpcaY1EEODHCKK1feL5f+u2s/VGO/A267PuMb0TJmgFOE
	 P8GRU49eeruZmjKrdPd71JnOVu6Faq//SqH2ZwEbY0jLsuK5l43/EtrPdnWeCDZnfQkWH
	 q3cevPNtZqXAKv2LPvM7PcUZIIrzgfkI69xKoSnudvdnqZznJH1miqU4VQ72Iv62UBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798400849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kKFAIefbepew6WqyKBTKzrdLteg36iJYDqD9BFlu+K0=;
	b=XAjvI85JGenPRZ8K53bFY8CT0iEdlvKtKYi8uJd/jZXlQOhZvzQbqKfu1Fme4Cxpf0Y6
	 3B3gLMja7ig17ZbW3wlc3QaoXXO2qhqgRQACAu+QlVadxI9kyiQD2biYMZxOC9Y+biFze
	 pVxd92X8nURt6JztrAysRtaqCvPkIpzr7rR9mPXxpKDmF/17RGnRX2ETUiezL8gtvoMS+
	 /qQvCrSle5jIWKZ6O67WVsZx9vgdIDaVnnEOk3a5HL0lcMio4kqbSWTeWLY/iIOvrOVCR
	 fQu1tY09eFrSZWb2MKWccF4UM9DTW0u8ME9fOruZiIXaGOXm8DUXG6FfwWFL/lPU3iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkJBepzD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA82606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 19:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkJBepzD
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6825c5a39edso348507d50.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 11:47:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798400848; cv=none;
        d=google.com; s=arc-20260327;
        b=Mv70Ho0bQuW6hjeFL9osR35AKZNzvkaIbyUG6spHb2Qcrta+L3MmrClNGA71NX+NVw
         Cl1SigVwEoJm54sj2RU8Sk5j9SHR/e6Z7BcM9GpbI3smF1DMy5253bOt0TAQd0T1fpis
         RMCcS9828WBZN4mMTx8wJTFeMefg7eAuWxtvdvoSG037aeAky+Lv8jLSEvmVdCKPK2fD
         zkQM2B3U6dM2mHj2MC8M7DFHooGXK0VomxrLv6sVZFWJL4r0CMX4yW9GNoXwMJO8uTpR
         sxI9/uFit3D1treC5HxsJ3klYCvYAcvzZ5PhegrR6lgd8Sz5gjWjk7ZvYyOltxtdvcwB
         CP1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kKFAIefbepew6WqyKBTKzrdLteg36iJYDqD9BFlu+K0=;
        fh=fJTvNhOwO3AM3tYUbNMUqA+BVc/up3gAa8zqoR5nDD4=;
        b=CGzgePbBhwUtjJwlJ039gx9DbQQW/3Ed1clhNeZk8ZqqLuv2kNg9Sa6aJgdmndprRj
         UUC9+0JvOK0A+32zqFxZq8PwBJahsUUY/diexwd2bsDScByl70i+Pzygmv1kX69eEb+v
         ZQ+atV5z/ubT9bQl9INXrJOaRlj/PXNa7HnSfBoq5jniFZLmFuLXm3kXfL4M0pASWCri
         5RhjFaJlB3qE09SXKDy5xoKh0OqB0fdVD6FDAztq78lXxEEJpHRj1nnOKINxd4PhCCut
         nKpdodVN9snGniTyx6bWvHXVqddl8CvboOiiPG63+paAvJhlfl8xyM7UbbFSKQr2ghI1
         mvdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798400848; x=1799005648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kKFAIefbepew6WqyKBTKzrdLteg36iJYDqD9BFlu+K0=;
        b=TkJBepzDanfqzKmuUXbb24l9DlfxB5uBc/Hj9isRtLyW4Wr3BUbwfy7OfQT1ZSFFBK
         GlBGQk62OR2/eleym/oyxN16nSTXNJlgx8tEUUsE26d7/P2+6G+LmOV5+Sf2r/FHMcjT
         65YvzJc1NtcZLulsiISHpe+flwROEmxdmd8IgtvxU270tMeJIYCLRe5gJbKswPOF1U0I
         NGPUyadCKPlCl5eRt4nxYz+buBkWcSHhf927MRoYfKaaXCEtq4vfCNs2VTgD02Y0X489
         wfVhELj5kxcEciXxDe+yrlSg+K5YRgofSLRL8qw07VHCaHwDYQGq/olf19q5dt++qXdG
         xRbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798400848; x=1799005648;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kKFAIefbepew6WqyKBTKzrdLteg36iJYDqD9BFlu+K0=;
        b=XZ7Zg0PAvHR80MZt/nZb9sDWS3ZUtQY09BIBci2LdYwWG7A8KTHEPWrDoHSP28E6Os
         /8LYlB1RwWwPAfnk32A+zpotFghDoN5br2kZHouEBvgzFz3icH8e1WNRsr82/aWg5Jz2
         w8L9nKMVduEBwUEVuzB3fU/9Tgydf3OZ5IA130pWli+ZRvKZDfhq8Ngmcpnkh0PGKiI1
         V8SxvirPUmsh7wQ2QvISn1ORUHj7A1k9O3YooG65m9Sxk9uKVXvkvGvywM9PVLILLxhZ
         Mrm0u7JU6cQxDofdNTOUyeNWf+HkqqupI7Uz6h6KL4I/7VZIW0qW34ZpPLc/1tkRtA7Z
         QI4w==
X-Gm-Message-State: AB4q+uFUD5brE9Ebow1aCUUxzUYH2PdcMZK4wmLgwpn5vWqtxPTUxSVI
	d78aGA6fNsLHGxHan1oJApVZxcAHymQB9UEgnWf80C3hPDKg3ZJGCH0QorWExs50UApUE3LlXvm
	Lly84S0dR594jf4pps0i1Wd9MrWxDQErTy21QQ1w=
X-Gm-Gg: AZFdTZdwXZpf8wFHVmUSeeASFYghD6wBuGsw92CGZJLhDVOBJxxGnaoAgFtHATOKX7b
	utY4Sj1pUj3uu+8JOI7j355ouzBhVEAYQ1gAVdXzQPYtXQoh/LlWiAgucACjTg633b/KgBvtsJi
	pnT+cv97tlj6h1FOyAeRXUR4XoawOatO964AEAfNLMCAfpps8AFtbty4TaIz9VWCI07s8e/9st+
	3qiFJi1ioUZV5lYKC/7NloOmACl5xaGpDahfoVo2LPbZrHCxChS1dgIxB9+/z2XLgeHaNihbb53
	v+QszsRCkpm+QYCXB4R6Wo6rk85Q8W81AOvHgwJbqSoEi6wdyTJUIdnF0CeHrVp3fwtQ3/0JK93
	9pGNPz1zH1V2n5FRfqQ2BcZKQhrdj74A1s7/yZ5jwWaoYdxuwnHJlwJ38ta1WHfO2bIdrySJJmf
	rBFd9FsCcu1wDSA2bWm0jwfu7rX1d8bUK64KM2OBBItMkjxDCCSBId3nVUepRaNl63BjtyDt1n6
	Yf4cun805qx1Faa8I6ngiBkzCUnQw==
X-Received: by 2002:a05:690e:14c7:b0:682:c83:54d8 with SMTP id
 956f58d0204a3-6820ebb0e81mr6828456d50.98.1798400847591; Sun, 27 Dec 2026
 11:47:27 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226090907.2693458-1-rolandschober1968@gmail.com>
In-Reply-To: <20261226090907.2693458-1-rolandschober1968@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Sun, 27 Dec 2026 14:47:16 -0500
X-Gm-Features: Aa3M54qbCd2B_tXMxmK4sp5EG8Zo46iTLariimltVwjw1ruLahXZnof1sKowNzw
Message-ID: <CABBYNZLocor2W-hBHrJEZn7Bx2MK3wBSemm7NEa1X6GZuEox8Q@mail.gmail.com>
Subject: Re: [PATCH v2] Bluetooth: hci_sync: Fix missing random address of set 0x00
To: Roland Schober <rolandschober1968@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roland,

On Sat, Dec 26, 2026 at 4:09=E2=80=AFAM Roland Schober
<rolandschober1968@gmail.com> wrote:
>
> Advertising instance 0x00 has no adv_info, so the random address of its
> advertising set is compared with hdev->random_addr, and LE Set Advertisin=
g
> Set Random Address is skipped when the two are equal. hdev->random_addr
> is the address last set with LE Set Random Address, though, which scannin=
g
> and initiating use and which is set at power on when the static address i=
s
> the own address. It tells nothing about the set: when the wanted address
> is already there, the set never gets it.
>
> The controller then refuses to enable the set, as it has to for a set
> with a random own address and no random address (Core, Vol 4, Part E,
> 7.8.56):
>
>   < HCI Command: LE Set Extended Advertising Enable (0x08|0x0039)
>   > HCI Event: Command Complete (0x0e)
>         Status: Invalid HCI Command Parameters (0x12)
>
>   Bluetooth: hci0: Opcode 0x2039 failed: -22
>
> Set Advertising answers success without the advertising setting in that
> case. It happens at the first connectable Set Advertising after power on
> with a static address. Directed advertising has the same comparison,
> after it removed set 0x00 and updated the random address.
>
> Track the address of set 0x00 in a field of its own, which is cleared
> when the set is removed, and compare with that one. Send LE Set Random
> Address for instance 0x00 only when the address differs, and use the new
> field for the responder address of a connection through set 0x00.
>
> Fixes: a73c046a2869 ("Bluetooth: Implement Set ADV set random address")
> Assisted-by: Claude:claude-fable-5-2
> Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
> ---
> Changes in v2, for the two findings of the Sashiko review on v1:
> - hci_cc_reset() clears hdev->adv_random_addr: a reset removes the
>   advertising sets, also while the controller stays up (DUT mode).
> - The comparisons in hci_sync.c take hdev->lock, which the command
>   complete handlers hold when they record the addresses. The clear in
>   hci_dev_close_sync() is under the lock as well.
>
> v1: https://lore.kernel.org/linux-bluetooth/20261225212835.2335803-1-rola=
ndschober1968@gmail.com/
>
>  include/net/bluetooth/hci_core.h |  1 +
>  net/bluetooth/hci_event.c        | 25 +++++++++++++++-----
>  net/bluetooth/hci_sync.c         | 40 ++++++++++++++++++++++++++------
>  3 files changed, 53 insertions(+), 13 deletions(-)
>
> diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci=
_core.h
> index c3acafaaeb7f..6fa74dd37690 100644
> --- a/include/net/bluetooth/hci_core.h
> +++ b/include/net/bluetooth/hci_core.h
> @@ -365,6 +365,7 @@ struct hci_dev {
>         bdaddr_t        setup_addr;
>         bdaddr_t        public_addr;
>         bdaddr_t        random_addr;
> +       bdaddr_t        adv_random_addr;
>         bdaddr_t        static_addr;
>         __u8            adv_addr_type;
>         __u8            dev_name[HCI_MAX_NAME_LENGTH];
> diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> index 31cbb4031b91..d8e889a75a04 100644
> --- a/net/bluetooth/hci_event.c
> +++ b/net/bluetooth/hci_event.c
> @@ -300,6 +300,8 @@ static u8 hci_cc_reset(struct hci_dev *hdev, void *da=
ta, struct sk_buff *skb)
>         hci_dev_lock(hdev);
>         hci_bdaddr_list_clear(&hdev->le_accept_list);
>         hci_bdaddr_list_clear(&hdev->le_resolv_list);
> +       /* The reset removed the advertising sets */
> +       bacpy(&hdev->adv_random_addr, BDADDR_ANY);
>         hci_dev_unlock(hdev);
>
>         return rp->status;
> @@ -1489,15 +1491,20 @@ static u8 hci_cc_le_set_adv_set_random_addr(struc=
t hci_dev *hdev, void *data,
>                 return rp->status;
>
>         cp =3D hci_sent_cmd_data(hdev, HCI_OP_LE_SET_ADV_SET_RAND_ADDR);
> -       /* Update only in case the adv instance since handle 0x00 shall b=
e using
> -        * HCI_OP_LE_SET_RANDOM_ADDR since that allows both extended and
> -        * non-extended adverting.
> -        */
> -       if (!cp || !cp->handle)
> +       if (!cp)
>                 return rp->status;
>
>         hci_dev_lock(hdev);
>
> +       /* Set 0x00 has no adv_info of its own: an instance which uses it=
 is
> +        * recorded by hci_set_adv_set_random_addr_sync().
> +        */
> +       if (!cp->handle) {
> +               bacpy(&hdev->adv_random_addr, &cp->bdaddr);
> +               hci_dev_unlock(hdev);
> +               return rp->status;
> +       }
> +
>         adv =3D hci_find_adv_instance(hdev, cp->handle);
>         if (adv) {
>                 bacpy(&adv->random_addr, &cp->bdaddr);
> @@ -1532,6 +1539,10 @@ static u8 hci_cc_le_remove_adv_set(struct hci_dev =
*hdev, void *data,
>
>         hci_dev_lock(hdev);
>
> +       /* A removed set loses its random address */
> +       if (!*instance)
> +               bacpy(&hdev->adv_random_addr, BDADDR_ANY);
> +
>         err =3D hci_remove_adv_instance(hdev, *instance);
>         if (!err)
>                 mgmt_advertising_removed(hci_skb_sk(hdev->sent_cmd), hdev=
,
> @@ -1559,6 +1570,8 @@ static u8 hci_cc_le_clear_adv_sets(struct hci_dev *=
hdev, void *data,
>
>         hci_dev_lock(hdev);
>
> +       bacpy(&hdev->adv_random_addr, BDADDR_ANY);
> +
>         list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
>                 u8 instance =3D adv->instance;
>
> @@ -6784,7 +6797,7 @@ static void hci_le_ext_adv_term_evt(struct hci_dev =
*hdev, void *data,
>                 if (adv)
>                         bacpy(&conn->resp_addr, &adv->random_addr);
>                 else if (!ev->handle)
> -                       bacpy(&conn->resp_addr, &hdev->random_addr);
> +                       bacpy(&conn->resp_addr, &hdev->adv_random_addr);
>         }
>
>  unlock:
> diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> index 1213df28abd8..04ce739b3218 100644
> --- a/net/bluetooth/hci_sync.c
> +++ b/net/bluetooth/hci_sync.c
> @@ -1279,6 +1279,21 @@ static int hci_disable_ext_adv_instance_sync(struc=
t hci_dev *hdev, u8 instance)
>                                      size, data, HCI_CMD_TIMEOUT);
>  }
>
> +/* The command complete handlers record the random addresses in hdev wit=
h
> + * hdev->lock held.
> + */
> +static bool hci_random_addr_recorded(struct hci_dev *hdev, bdaddr_t *rec=
orded,
> +                                    bdaddr_t *random_addr)
> +{
> +       bool equal;
> +
> +       hci_dev_lock(hdev);
> +       equal =3D !bacmp(recorded, random_addr);
> +       hci_dev_unlock(hdev);
> +
> +       return equal;
> +}

Perhaps using READ_ONCE would be better if it is a single variable we
need to compare, also perhaps this is a false positive because the
likes of hci_set_random_addr_sync can only be called from the
cmd_sync, so there should be any concurrent thread attempting to
modify the address.

>  static int hci_set_adv_set_random_addr_sync(struct hci_dev *hdev, u8 ins=
tance,
>                                             bdaddr_t *random_addr)
>  {
> @@ -1289,13 +1304,16 @@ static int hci_set_adv_set_random_addr_sync(struc=
t hci_dev *hdev, u8 instance,
>
>         if (!instance) {
>                 /* Instance 0x00 doesn't have an adv_info, instead it use=
s
> -                * hdev->random_addr to track its address so whenever it =
needs
> -                * to be updated this also set the random address since
> +                * hdev->adv_random_addr to track the address of its set.=
 Keep
> +                * the random address of the controller the same, since
>                  * hdev->random_addr is shared with scan state machine.
>                  */
> -               err =3D hci_set_random_addr_sync(hdev, random_addr);
> -               if (err)
> -                       return err;
> +               if (!hci_random_addr_recorded(hdev, &hdev->random_addr,
> +                                             random_addr)) {
> +                       err =3D hci_set_random_addr_sync(hdev, random_add=
r);
> +                       if (err)
> +                               return err;
> +               }
>         } else {
>                 hci_dev_lock(hdev);
>                 adv =3D hci_find_adv_instance(hdev, instance);
> @@ -1641,7 +1659,13 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev=
 *hdev, u8 instance)
>                         }
>                         hci_dev_unlock(hdev);
>                 } else {
> -                       if (!bacmp(&random_addr, &hdev->random_addr))
> +                       /* hdev->random_addr doesn't tell: the address ma=
y have
> +                        * been set with LE Set Random Address only, whic=
h
> +                        * leaves the set without one.
> +                        */
> +                       if (hci_random_addr_recorded(hdev,
> +                                                    &hdev->adv_random_ad=
dr,
> +                                                    &random_addr))
>                                 return 0;
>                 }
>
> @@ -6396,6 +6420,7 @@ int hci_dev_close_sync(struct hci_dev *hdev)
>         memset(hdev->dev_class, 0, sizeof(hdev->dev_class));
>         bacpy(&hdev->random_addr, BDADDR_ANY);
>         hci_dev_lock(hdev);
> +       bacpy(&hdev->adv_random_addr, BDADDR_ANY);
>         hci_codec_list_clear(&hdev->local_codecs);
>         hci_dev_unlock(hdev);
>
> @@ -7474,7 +7499,8 @@ static int hci_le_ext_directed_advertising_sync(str=
uct hci_dev *hdev,
>         /* Check if random address need to be updated */
>         if (own_addr_type =3D=3D ADDR_LE_DEV_RANDOM &&
>             bacmp(&random_addr, BDADDR_ANY) &&
> -           bacmp(&random_addr, &hdev->random_addr)) {
> +           !hci_random_addr_recorded(hdev, &hdev->adv_random_addr,
> +                                     &random_addr)) {
>                 err =3D hci_set_adv_set_random_addr_sync(hdev, 0x00,
>                                                        &random_addr);
>                 if (err)
> --
> 2.47.3
>
>


--=20
Luiz Augusto von Dentz
