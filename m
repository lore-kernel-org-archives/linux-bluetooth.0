Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260530;
	b=wP1hfH5vLenMsxueOUkM2egjAP69BglweUmH9tW3vr6cTmQcYSOiVLMrvUZs0sh0L2+P
	 47nCwclhKPRGeU5EnzZzzMschdVqdhiEjkobslvOpBsX+plOzvEjunPCQl6zXEO2MpUrp
	 9a8w3lRV/kQv0MzgvG25UQiEcy1Edi1uSze6JoqNNviWu5o+vWxsliHtZBeNDtEh77HeP
	 /jLLS33hfUkzqcGHMbEec9yM1GHWkFMSaKvyZEck2QZWUiKAmWHPWiOV7c1HWMp/HwRS6
	 2Gkf9112gI4lDGZqAEZ047TFZWYqnmWkoBvF1R5TQvtyxvNzM9538yDe57QnePYW3HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hJjsui/igxqCFUx2yqNxJDFrrSelIeBrG9xrsqQBzjY=;
	b=WtW4OoylqRkSuIRnGeSjMZP5OseecTyhSWqEBMv0mTHnjs0DA5/uJNuXroi0+Um1Axo+
	 nG9ARBW0Gck9knZ8fQTHCOiuMK56ROggpzCqVyXKO4TrccKAmLDdxXOmcDn5BTpOqYaWj
	 DbfR3yDqbnMi6Q1kjiTLxJT1zAjxYNOxd6zebQ8VMfOaqnsakNufco1D49CQJ1DSr6Hm+
	 VjHFMlWGIfFgxVOz/BCgjnx77PZh7+o7wJFE4tinbj4Kef1vr7A2Vi8j8XAhbWnEKD4Fm
	 Oi0ktM/HFi+3H8s+RU9R5CX9pk0dkW9lQJlYN9ETMGwpR+uFgqkWX1xSqH0WjTSUnxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0CfaDJL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76BF606A6A6
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76BF606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0CfaDJL
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d07494b0so1738877b3.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797260529; cv=none;
        d=google.com; s=arc-20260327;
        b=lR/9f6cfPJiBpZBfgQvuQPu3utVMyPp5eZ2x0Rt7z18/NLVwHVOy8myscx+XbPh4iH
         m8kAmR1GaZ9CiJgZOgLpoch62aURB4P8RTLwpI6Z+iBvdLCO1PxZV+HwyYbqms9WAeJW
         R05MVRZGFKAwwWkkUBBTnzJVxMSXzCrJrKu/DAxvmTOGRs739XnzhlYJj5p/vtZRzdL1
         MCQG1GcVf2ujbd7AfdC8eNoi1QzpPQk4BkW7beHb59x6QeA01z+ex49J+5w1CjJO1bor
         Sg1vxbYzCNjSK4lM9ZTrBN6VshZ3nh+f2xQvIG+ILpLICZgKMD11xpO4L5dZqCxeRWZc
         ZQZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hJjsui/igxqCFUx2yqNxJDFrrSelIeBrG9xrsqQBzjY=;
        fh=1NfgM67IkuAUquK73yYevsojtaDuzrdeq5zK9r3pk/c=;
        b=rkxDS4mQ0Q6rMgElLdqDFzw+lp0g70rEfsMu06hQURPq8I7eKiy8XqUnNoLexf7fIT
         BpSKg7K8MOUnYrTxlNdDoN/Y7nOAvEs3fiVChhF7X84I2n86SqyJC+2fr0+9xWU+CyRZ
         72Udmlrix/1xiIKZJY35VaggLt8B6cBNWM7US2I1qbhuVPHQOzd9fOPk6jQeidv9uKTf
         +t5mRmp+mvBomL3adx4qd8l0zQs8fFWovoX4IEJ8FhyQvIyOl/0yk0XyY1JwYGyr2Chq
         2wDzSoW7VLhkcM99QzfyclnClFIYh3mj05pMKB5kHdQhhn7TXGCdp+9apX1pFcG09E0I
         +YPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260529; x=1797865329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hJjsui/igxqCFUx2yqNxJDFrrSelIeBrG9xrsqQBzjY=;
        b=Z0CfaDJLIJSQCL4ZoOblbd93y6ShKmnmsR1+gHtkZXI7iWJqXTD/sB3cHJP7UykUpK
         cQqf5SxnWXr8ROau2rHTn87TNuf1PyTRB8txZfoDFkYFBcWt7Dv7fIIMBpfAJF82r0nF
         fxAR3XWqOgdQCzrn6xbJBy/4hFe2IKI3rqV66l3MSyFLDCILv8OhxZY3l7herbckp34b
         Y35H7Yk3N4VRCIeVosl482VxRKymTJL9VAHK4MhaQOUeLTworXNHIaQsaHSAQLVSrG8T
         sWazzoLPUloQaRRpv0OZ7OIvPJW4reMSLndXKI2otDuprhdvuqgKwt/cuPVtuZgtPBx9
         h5ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260529; x=1797865329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJjsui/igxqCFUx2yqNxJDFrrSelIeBrG9xrsqQBzjY=;
        b=C7tFuD70sB024Ypnjxpg9HYYxot/SB3h6wsvbbrhqVgwC7uiKpiI6Y1pVfqqc2dnvL
         nIU4TeLa9ygn5oxCuO3gChnOqPM07LtVBrjk0WWRhb/A1MVfx8hJ1BqL2gJPBiF8ezHy
         p+TPWxKBQIFLlQobqG5RKbKpoTyKWxD8sByox1Xlp2UJBGuDVa0MbWScfLtdOLzYYGvI
         e7QBKcVJhYUephFH7Y8+R/Xnk0tu+tqrGH1XXj+svZE52OC2SXd+IdwJyR2gF6BOmPre
         By47ZTxfj3Mi/bpwOFZsDAh/zYJWIs/ezxcCMNLo59wy/XTcpd1hqkRmKz/xnt6SW4x1
         fDXA==
X-Forwarded-Encrypted: i=1; AL+hErFJdHgyl3xhvnNBYpE15algNp9m0Qt+8C+cHMiePl5Z8i6bh6PExkuWksVCnZtGNC+dSeT8Le50WM/awzXhwLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjl7EyGIdCu+AP4lTzb0UYu86H7GLPfSdXxGWVWXszuFyLseX+
	Aj92zeVJg5lfy+lTRTzvUJThL/7PLRkqM8Bb3qcI8FuQ0QI5dJTfKaqyUIxbEZJqyT0Rwb2Ypd6
	pKPoCTJyhD85dSd7tOxNz49vp0Rbsh1E=
X-Gm-Gg: AZFdTZfRhwi6nsDCY7vuldY/kUgbpyWEpAgXYRAmElVj5weijT6AqRFapTnpNP9KCho
	3qc+Vo2x9XzNYjeMPOPRXqI2WAtR29M7MFILAO/XZs1RbQvot0zrJ56vbfOUkYuAf3/A9tNxte6
	REKYg/qTMPFM6S3sIydMzM4oLK3+eVmNQRsuELHOguxOJMta2Z25rnyWwTV/T+HnScGUbMhcQf6
	Ix7lSliEekV0diCPXFpEThho7VtwvO6IeGj4auFdcXAYcIFQwIHDDgND2l7oS623pJ/eEVzSaPe
	RPlBtA++1Yj6hi4VjAF+VlCfTNOqXiLAG0W8AoeyS+Ujh6aQ3dd3LwQAPEwGIuAGWkXXDiBtTm4
	Yz3RiloAmFwYq9QFW9tFj5+MvS+e1zxg9QPK2bSlWcLzlXcmdT7c/Q074obyfswlmiZTVgOr6WH
	4fm3Ec2kENV8zLuyM+WD4AWsC54t0bD71f8fbCmdld7UJnxl7iciZNqoySEso=
X-Received: by 2002:a05:690c:370a:b0:8b7:31e9:68cf with SMTP id
 00721157ae682-8b7a0c9e74dmr1048027b3.28.1797260527531; Mon, 14 Dec 2026
 07:02:07 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-bt-phy-fix-v1-1-f876603b5d19@lvkasz.us>
In-Reply-To: <20261212-bt-phy-fix-v1-1-f876603b5d19@lvkasz.us>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 14 Dec 2026 10:01:55 -0500
X-Gm-Features: Aa3M54q937GJARaIOulGbJfdt7ksPYsWBbF4pxAcsNpQj3Zt6H_e4byFTve2tZs
Message-ID: <CABBYNZK2FUK3hg7CPjYjzcSeXHs18_D-cYpsqMLxhf7HUg0qzA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: hci_sync: skip LE Set Default PHY if only 1M
 is supported
To: =?UTF-8?B?xYF1a2FzeiBMZWJpZWR6acWEc2tp?= <kernel@lvkasz.us>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lukasz,

On Fri, Dec 11, 2026 at 10:58=E2=80=AFPM =C5=81ukasz Lebiedzi=C5=84ski <ker=
nel@lvkasz.us> wrote:
>
> hci_le_set_default_phy_sync() sends LE Set Default PHY whenever the
> controller lists the command as supported, even if the controller has
> neither the LE 2M nor the LE Coded PHY. All it could set then is 1M,
> which already is the default.
>
> The BCM4345C5 on the Samsung Galaxy A6 lists the command as supported
> but rejects it with Invalid HCI Command Parameters (0x12), even for a
> plain 1M request (all_phys 0x00, tx_phys 0x01, rx_phys 0x01). Its LE
> features are ff 00 00 08 00 00 00 00, so there is no 2M and no Coded
> PHY. The init fails with -EINVAL as soon as the controller is
> configured, and the controller is closed.
>
> If the controller has neither the 2M nor the Coded PHY, skip the command
> the same way it is already skipped when the controller does not list it
> as supported.
>
> Verified on a Samsung Galaxy A6 (BCM4345C5) running v7.4-rc6: hci0 stays
> powered with a configured address, and scanning finds both BR/EDR and LE
> devices.
>
> Signed-off-by: =C5=81ukasz Lebiedzi=C5=84ski <kernel@lvkasz.us>
> ---
> This came up while bringing up the Samsung Galaxy A6 (Exynos7870) on
> mainline. Without it the BCM4345C5 controller fails to initialize, so
> hci0 is closed and scanning does not work.
>
> HDT is configured by a separate init step and is not touched by this
> change.
> ---
>  net/bluetooth/hci_sync.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> index ece4d8e44713..cc0abfc6a3d8 100644
> --- a/net/bluetooth/hci_sync.c
> +++ b/net/bluetooth/hci_sync.c
> @@ -5739,9 +5739,11 @@ static int hci_le_set_default_phy_sync(struct hci_=
dev *hdev)
>  {
>         struct hci_cp_le_set_default_phy cp;
>
> -       if (!(hdev->commands[35] & 0x20)) {
> -               /* If the command is not supported it means only 1M PHY i=
s
> -                * supported.
> +       if (!(hdev->commands[35] & 0x20) ||
> +           !(le_2m_capable(hdev) || le_coded_capable(hdev))) {

This needs to check hdt PHY as well.

> +               /* If the command is not supported, or neither 2M nor Cod=
ed PHY
> +                * is, it means only 1M PHY is supported and there is not=
hing
> +                * to set.
>                  */
>                 hdev->le_tx_def_phys =3D HCI_LE_SET_PHY_1M;
>                 hdev->le_rx_def_phys =3D HCI_LE_SET_PHY_1M;
>
> ---
> base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
> change-id: 20261212-bt-phy-fix-7a8310192157
>
> Best regards,
> --
> =C5=81ukasz Lebiedzi=C5=84ski <kernel@lvkasz.us>
>


--=20
Luiz Augusto von Dentz
