Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314154;
	b=yKEHo43k4SaxR7JwFsrFgSku0Bs2edFEiOcE6BF8tVeG3SlTQK7nN9cjAWgU/5Uu4GEM
	 zUiTu1YgV0JMjij69CD9G/5t89CnR+d1PxJI+b0YkmX5V4+VD+WXL7i/UezJJ4ExeOs42
	 qBSM+n4BYdafLNFvnKkE8t1Lb14ZyXH890kiMAL0/zPGEitknNInmk0n9UgDDD4U4ROS8
	 DwGmg4jueDaau90OOGl+UNvHmX/Uo9i2fX6FrF+OAU8hAb29FtjpS017OlWU6j76acAhw
	 iHE44d2BPrNO/O0ifq1XpTEl5azPFH2/k5PC2w0yiCpWhitp7vrAgsP387rU2vnpdgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Mpl3l9woye6anoCrZCxJBAvRM1CIl9GSqz3C2QKyi/g=;
	b=i/W9CVDaXlHxmK6E7cT3K8htavm9N22snzwXsRExlB9zvsoLqIldNgHLp3q2PT/BTlCl
	 Wjv3NKBkkjCCN6klX0dbRPvluWQ6AgNnIm2LyUAu5ZX7eHUqgTmJeQrtA8B/+pvI7G++f
	 IGfeFdMsarJAScDhC7rzmf/FjJemcc5W9c0JTEjQO4pdwC+7t3cWn2+vm6oZLQTwZstk8
	 U+1Jc2BsRGWZoTbFhCHzS7tkLVAwWeZ8oEVp+vrNeWGN9c0pT2JvKSK1YYGC01mIhK5Tx
	 HSNsEiz3cZwEjEZGUIOAlGbj17SvkEesatrTbDRkzSH80vpYAzfJ4FimAgwm5c8XLNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVT1Lord;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A69606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 16:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A69606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVT1Lord
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso17313832d50.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 08:09:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796314153; cv=none;
        d=google.com; s=arc-20260327;
        b=p1vIi/Tqe/Nq395F4MRWLpG5f3id70/hAXA1tBORUHi0lIwL26r8RfaTMYq7bBpnoh
         cuJNNYM79GBd9uGQA+zkxoAFgtun1QImL6RP9jA2+S9SK/o+d67YXGu/DHzD2rWUYoEe
         UUeTp4htsJAJXNVuIlTPW6eQjiO9xtTVGacV1+rT07l2CsGB4TpRLkgujKFLzE3xAfwH
         Q9Kv35AI5yzQv5tGHvlpm75UAFT6nHqFQ57H+1Ohy3Vpyxv3uipwzrHe9N+Y4G5ATMuv
         o9lfmnaX9NjC3rSMQl3ZltbqorwJCwDcafpRUlBYsoLTCTR9DYyK2VV2jTkiXPdADtaK
         k85A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mpl3l9woye6anoCrZCxJBAvRM1CIl9GSqz3C2QKyi/g=;
        fh=bBjGkl3+aVWdFsAVlfKO4cMxAXK3wzTL7LkbIsjlXVM=;
        b=X/luL3v2qI1IZJCCcyHWEhFL2c3ShQiJTeCDDlJoef9K/97dN1wf7z+afgTWPi4vef
         A/oiQ4r6uJld9DzpHLkrRNH67+d22Z3S3CDZHLovZLddsAf6GucIfK48IY940BWZcCIk
         RbRqkjWcCjdpD9mpyY6CcNfMN3Nvt5BsXMHLKtms1LZ6nBVD9HdrB+OlkwV1HT6bEnMn
         yHShRetNI9Gpv9wIPS8VNh10VO4RM1SST1vuIBPmmnkjn/oE1NIF+g6vMXSuZhXrWzKm
         pkDKWWwXijPHC6sTtaQGZvKZ8+mxY/lOE3ExomUKHQjZkAFz6J9oK8GS/Vfv7vd3qJ89
         AvjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314153; x=1796918953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mpl3l9woye6anoCrZCxJBAvRM1CIl9GSqz3C2QKyi/g=;
        b=QVT1LordVufZgUtrCemWbs352qgUA9f3DhRiqK68rD1/OxbFbZeyCycsQ/mVOhXXME
         hW8+XHBiVA7ME5vEy2yVarJe0s56e79w3Oh1oCebZcmNEp+yECrY2xzjVIdDSo1T64fo
         Dv0op58q2A7uEUuK6IoBDBN4tjxZAdRMZXw3JioS3QJhjfduMFRzUMbJ0Bv+bbx0T0Ob
         F5xQFXAQaEhsCThuDhbBqvOwV7fnKjhtZ3Kkz8EvwsYaNblFNu/rTKQ6hVGg3UoRivWq
         1v7wfdiQPhIfUmE8+CmVphTSxAVd+dHuq43MQy2O95BObHh0922iTAkKtITUyQIqFJFt
         m4Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314153; x=1796918953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mpl3l9woye6anoCrZCxJBAvRM1CIl9GSqz3C2QKyi/g=;
        b=nQNZcgie8R7soy7bxmxwhExhwOQCTP1gpxTIlMTfZb8AEqLsdKeWyIL4UVcGlmvV7m
         CBCVNyK2FM2twb14KWdEbCT51RaY9sK3zYzvE2Qvl1AKjfYZm4SAQo7X9ZkqNOmtkcIY
         L/bVzsGTYZfy9hMwoHw25dN1QJSbT4RH8R6Xgek2sOo9QBOAISJcL7yAu1WBxOwgzlSD
         uy2idkPgBEUmoba+pKleVygWcOebE0FtETebe+LLw7tEz6yYO+8k/QPeHlvc622NgdyS
         wZ/RCg8FzzkKHZkWi4Utc6wGj6tETHhBYEnyAe+IvjG5jtlrlh+YjzILyUxB40moMKnl
         tdkw==
X-Gm-Message-State: APuU4Z8zDqPnuLTUx/3z6CqLmiGx8hehd8vjg5mdM/Ge1z3fuu4DdVIx
	YjT3JpTFd+8FqSofauij+xPZZrF5fEspv+6tloxidOAPgoY+4EzHurVArdntPmrWgiFz4tnVnGX
	0TRBcv2fARlVh2uGa6weW5KjSUfPqVFx9fKLp
X-Gm-Gg: AZFdTZfFLHzpyKPYXR4w38lf+Gh9RtXuUP0JibJgk7mFGDeG243Ososa4dJkQiq8N8y
	lEq1ED+NnSfODSnXYHwhMhkPDz9bx2FvUpdOvpZDx68oOY/2SL952V3BVKOm1Ef0dTCl5KEsy+m
	wxGHRs4eRVrUnqJVxXkJ7ogWQAsoQwkBFCLtYNYpldRJxqMtgHIr0cWxLvG+dcr/WYUciXPVlp9
	jSREvt9Y/iJoLEZ9HY/vSix4jtHGx4V2dX+AOQLaXomB3ASgbrmeYUhMO9CYAylcsAgkXcn1zgr
	Vivt1NoNIWLkC9Rp+veTFTQeRYhe7PMU4BEyV49J0TAE+TwSTjltTsDaAx7BXVArg3ckXpU3kUC
	T1tDfasq6VWvc9Ob56H7TSlAercv526AYjT6SnAM0kNaSc6vFOiVc+IuBcuLTEfGUaBLT1903Q9
	donemiAMlAJfwUkXeR9e9fMNhV6nMfT7BPeWau5HToQvFf8U9NNxzHJBZ2i/w=
X-Received: by 2002:a05:690e:4145:b0:67d:ea17:7b42 with SMTP id
 956f58d0204a3-67df43f2ecdmr17505066d50.25.1796314152325; Thu, 03 Dec 2026
 08:09:12 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-gly_hmt_clg-v1-1-894499b77db1@oss.qualcomm.com>
In-Reply-To: <20261202-gly_hmt_clg-v1-1-894499b77db1@oss.qualcomm.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 11:09:01 -0500
X-Gm-Features: Aa3M54p_ZJOq20F0JoA1rKbRma82ON7d4TbuMxw4D3Kl9i_l41UQc156FT1PLAM
Message-ID: <CABBYNZJ7zkxh664W=ZD-CHGOVysOkDhs4eQY0RiYO8ctqsp=Tg@mail.gmail.com>
Subject: Re: [PATCH DO NOT MERGE] Bluetooth: hci_qca: Detect QCC2072 on
 WCN7850 M.2 slot
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: linux-bluetooth@vger.kernel.org, Zijun Hu <zijun_hu@icloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zijun,

On Thu, Dec 3, 2026 at 12:45=E2=80=AFAM Zijun Hu <zijun.hu@oss.qualcomm.com=
> wrote:
>
> Glymur CRD attaches WCN7850 by default, but sometimes a QCC2072 M.2
> card is inserted into the same slot, so QCC2072 BT is not working due
> to the wrong BTSOC type.
>
> Fix by correcting the BTSOC type according to the BTSOC version.
>
> CRs-Fixed: 4767055
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
> Not for merge: board-specific hack for Glymur CRD with a QCC2072 M.2
> card in the WCN7850 slot.

Why bother sending this to the ml then?

> ---
>  drivers/bluetooth/hci_qca.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index d51db761f5a6..a759a7059a2a 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -2031,16 +2031,24 @@ static int qca_setup(struct hci_uart *hu)
>                 if (ret)
>                         goto out;
>                 break;
>
>         default:
>                 qca_set_speed(hu, QCA_INIT_SPEED);
>         }
>
> +       if (soc_type =3D=3D QCA_WCN7850 && le32_to_cpu(ver.product_id) =
=3D=3D 0x20) {
> +               if (qcadev)
> +                       qcadev->btsoc_type =3D QCA_QCC2072;
> +               soc_type =3D QCA_QCC2072;
> +               soc_name =3D "qcc2072";
> +               bt_dev_info(hdev, "Correct BTSOC to %s", soc_name);
> +       }
> +
>         /* Setup user speed if needed */
>         speed =3D qca_get_speed(hu, QCA_OPER_SPEED);
>         if (speed) {
>                 ret =3D qca_set_speed(hu, QCA_OPER_SPEED);
>                 if (ret)
>                         goto out;
>
>                 qca_baudrate =3D qca_get_baudrate_value(speed);
>
> ---
> base-commit: 738af1958d2e7205008ca818352199ae8e454509
> change-id: 20261202-gly_hmt_clg-c50c8712232e
>
> Best regards,
> --
> Zijun Hu <zijun.hu@oss.qualcomm.com>
>
>


--=20
Luiz Augusto von Dentz
