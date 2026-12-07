Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.129.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614512;
	b=uutBdo44f/7Agzy2sGtS77GpOzGLlksmYyD/jVzEFJ3CRBo5qpqNZAjtasGXAGgwGtIb
	 MnNXj3wgSfmaZ9mGbAcP+prJ/RsKhaoZkbAvRd4c+wS2WCx8Q7aKDHoVtZOr/EdWYbDiW
	 s5iUX4KNDtbrKoq+Bgv7EWeAsVXs+Tj+hYas9xwY8FQnl55+t38YkNXkTjpkdiYYsQF/Z
	 X1kBuilr8mjeeuk6TukMd/+ApFoNVYeiphWKIpM5/ejPNkQtrsmZsGAMnWpF2JfP2e0CM
	 FajFX3qVknIlXiWU2Rr3FyxmfSsw9Toqf+PB823JBUWOTNzwRLkBgd8e9ZfJOH+Kt1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614512;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=dcYip0+LEJcHL0AbQjITV86WqW6f/OK7jbBuFn/9DNs=;
	b=3BCxpaHY2rdJxEmpcQ5oy2/GVGNkAV+1J51yH1/e4E/hXBdKoacV2rwYoHthh4C96iCD
	 vp8EPQ5dHDVqkC+oE65Udh4jKXa2Tv0695eKExZZS3H98mDqNU8Qs0S9t3gF3kVlUeB1J
	 qcPehcjuW0f90GrkYoAqAVGt9gBZ2q2j0u0abnkbw+z9d504zf82gr7W+2uhf87ltTEld
	 bwe/4LtC+UPIwxFZWcpYin3nM/A9kk9J2Q2YABL64H1BCrN60V+rHaEQlmpvjzpx13EW4
	 4Apw5/1ISckg1jTjgsVrrHGbCcDMHun7gbdGp3N9gdLQ2IPY+Yvj1kRFTbGDNvYWIZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="ruXczO/q";
	arc=none smtp.remote-ip=74.6.129.218
Received: from sonic309-44.consmr.mail.bf2.yahoo.com (sonic309-44.consmr.mail.bf2.yahoo.com [74.6.129.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E03606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 03:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ruXczO/q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796614510; bh=dcYip0+LEJcHL0AbQjITV86WqW6f/OK7jbBuFn/9DNs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=ruXczO/qA1/EEUidAZX8cP5mHJmX4Q93lTjfyq6wXw6musEjz8yMfTZgha1Flw2Fcw0lxPtIE45
 amYhqpV5lwaeAw5I8VI/wl+dhhkLJNqQ74UfulQiJqO6wr6r5G7pdT0VcS5KteUxHK/+ng6JeHl/i
 xJ1OjaimxzhlYKQ/m2oXQElXVZy7s7NHnPni3ChTMl4QY/Rbc0DpHx3QoUeqjOsVtpkhCr5EOqnWQ
 gmgseO/er8WhnddT0UIomFCtKpXosHCzm90qbpB3LE3dKG0XIEdGGD43fyIbFaUTeR7dCM1Cje/+p
 +2uBl15VRwEkMNBJnZkh2BUUQx/usJYSMv/A==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796614510; bh=94mKeBK1uFbDICPLGJeBvfs6h+BFygjpYNmq86TpCMF=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ThaSTBELgWl2nFAf3lczfH1pTTO
 PtDXWjelzZDat1OxSkCUMZZVLpSJgREO/QLcC93or4eqssLjno9L4LKeecLp+Ku7lAyp1LvvYrcg2
 NS5FtlT5rL6hGzDrw96u+PUtP+7sRpVYNrny3IOLFMQ9wuKVhaNMJU4vHJv1pEy3SVMNouxEmtT35
 1jDmec9tg+r2mry89X10t68G6IZEDFwZJ4Wlth2regfJh+hpqJ//C+z7lzCFwABSYTWdwi4R/Y11M
 PXZNM4EtppU6tlfRI0dfhjwq+1JQha2XiaKso+evfrHp3h8bnU/LR4XKfu04Jgiiematr/WSx7tZu
 SZp240w==
X-YMail-OSG: 3qJJ0BoVM1l12gtrJAu2I2JqNPy6GMmQQ1Pm3uQflgeTIMjJk_tAO3qY_fGVGdu
 OOERbux7Q6HPR_t90EPuXgAbu7O0ve70nYjzciSOHLXN2J5YWslW1qh6Fn1f2whJeMagjrtVNTpq
 4ukYMhv06T80RMkYLiz_A_BK.bOMMgiu9DB.ZcRGv4m6b5iCaBK.ZF5cQMbNn7YLdP.lt6u1C8.M
 A09tlqNFduRrDytZNRucBiVYlPMegunEr2ONfSWmKRLtgXrllGv_FyyhN9ynsCiRIIVJb3C7xH8_
 RIfAgqmmQzV_hBOjANVqTktljkHkdnLfGurJL9lPCFf3.r1lO_XZswQLKd5Xx0SnOIuHzDAS_.I0
 8pJBFaE68GrCh6QPjk86p_5lRNhnWVt7qjQtqDrYWoXtn7rTqH9ZiP5CuEiPY7uX5.V6H24VKiym
 3lOk0HHEbz8zBJ7_HwPXNzsvp1RVZHWeHziQoDpxus_uJlxG7lG9BDTManIvXHF_B7RKwwDje1bW
 bcMGwUSeZTEruEupDCowuEXQJEvWTc9rnSlzRrXUFGjIfVCxy0gWhiX.pdX59pW_RmQjZMgEhOVe
 QNnJr2_So539s01lbM2Zq9NvQkmTE6DcmVvcGXyqWz5xn5dPDqy30rA9kEQi55S_Z6zUfRaRbzbs
 otkg7G23mYQtwrvszCcRGZOuieshCKwC0RpoQkilcMSapZrtH5PdHJNwyzcPUzfP8CuDYe4Q36FA
 Cdj6eqON7l5dBesM2pEvW1yRis0q6_IHeICwWM_CvPE4tQUF0WZOJUI2Ir8k5bHh6xlz6SZ7TdS1
 XrHm2BAaN8ibUJZI10JBIUpR5mlufMQJOLm6Ys5vf..3Ql_PZ_YCfRz7MANtitrGWRHJeZPAJw5K
 SxJAj5rnlppA6YKLi9NvhMBg1FnbSB9E_aTo7jV5rdBgJclKYb1hRi7VrYEdwBMS5HrQymOgCpDp
 L.LtUl3mUg15Lyle805txIxicbmHI5_LSY10e6jW7i7RgZPGRb1OexaJieEoJNPg.sWVdECrRujI
 lebhGBpdGqXd06hCXMUgo9zMuhbhzXl9JbjpzndpaLPM7txkmdnBBu4CVykagt_AgZguzqVWAArt
 lv7kquQYOdfwXHc_76S_uVWWrafEzYj..0yYPh4Kep3rr.wy4K6Aski3OwTDZqTav8O7Ee__sjMt
 xLJ9C3oo.Hzkx0MF7V1xeYpaWa7sHLF15nijovstLaGM7Idqmi2DWFYl.SmjveBYq63XaqykUOp3
 fbNqHQlc.7k.LUpWM7eLjgzT4EcF92jyt43fxHizwP.F4HiVPLjA4.dLsmiDNMNY2MZH89Fwk2G_
 4OAH4zpcKYSv9b5NGiGuL_q1IxXKLuONlbsYBYqId.80TjCxxmBaJvhjcNF2DTBLmyHXFrfqXsW3
 aK6BXrogErmpRRHzLpv8fMAG52iFFsqZv2LSlrm3GZ3nNjbVxbzI5vH94jBFmbny6to.2EOdJXkj
 B9hJ4pzjjaEENp8dsi8KREVcVCIglN157qAvKXEI8_sGnCNHz9cI_iAvTjL6mdFAG_NM4Z2WhZuK
 .Gd901Duto1zmJytlLh0wwMHvXZ.FG5jcQqEjJ3GBni0gn7cJJd6PHq.B1MSGcnsb7UL7YrLUZMc
 YXitaYpAFuXCn2alb3_TDAFr4Gf3AXtq3yZ9SCNa2vf9zynvZ3NVOjMBmn9IC8zlX3d6Rf8bvYti
 BiATBM.ZIwiSZYZQ6nO7yZm.dmJkaRha..MoL02Aqj7V9H9q0UrhXfj.ypaxT1VYR2TiwuLUj0x1
 tnBled8EKaKY9WkOg7_ELy5.WRM_RllyWGPNaQvy_VnJVVdkwFmc.4U7DaE6ySDetMnP0bvfiaOW
 asQXG_ygbTbQ8RmiVsfeFptyB7AAd44XVtcrTwvKNL_EHaGjR9spwYo9z7vtcipD2aRCUue9bm3j
 zX3XSe52hcOA1eCETefZeXeBDOFU4eYpFqjW2w9.NPITDIIIOTgL_hVKdduAi74UBVaCL03SV9iA
 LP0Jo8mj3XOdGoJu.uN6wi5.W9.gX9NBggQIYFKoPIcgH4DZpEiwQDVyQ2JRmqgGmTAzZvHc6b9m
 8K6HRTqYTvMuW__z1N5qZmbygCETlEb9soINs4QEKIx4TXGz3Tj1RysmAx1r5ZBeMCuDZIVXh9hk
 jMF6bmjh.pylJ98w4HdeVccaghuZg8wzGqXRbotWtBwWtXOBt7fOfXPp4j2KhTxrQ0KGT0IZOIjB
 rQRmYFk048zwN7k7aQivxWtnj9HSg5nf0OxkoZw2LGwFYV5vI8NheM8A9yOnhuuY_Jy4vhAEU8Kh
 phRqZI5iDPN8N2vS9dQg5QdYALe3IQKE3g5TGKw0UNNzlodAg.ilg5ap.YFC7
X-Sonic-MF: <deaner92@yahoo.com>
X-Sonic-ID: c3c89909-dc04-4558-b5bc-d8d9be597dc0
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.bf2.yahoo.com with HTTP; Mon, 7 Dec 2026 03:35:10 +0000
Received: by hermes--production-bf1-8768df57c-22zkk (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 55ee3ba96626f3eb2e173fb2bf3176c4;
          Mon, 07 Dec 2026 03:33:10 +0000 (UTC)
Message-ID: <742efe3e-baa2-4ad9-a0b1-ca02424df149@yahoo.com>
Date: Sun, 6 Dec 2026 22:33:08 -0500
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Bluetooth: hci_event: Ignore Authentication Complete for
 non-ACL links
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: marcel@holtmann.org, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com
References: <20261130221722.530577-1-deaner92.ref@yahoo.com>
 <20261130221722.530577-1-deaner92@yahoo.com>
 <CABBYNZKvxQxWrwFDS413PDxR1MLP-QdpCi_CUBwoBd9WA6EFkQ@mail.gmail.com>
Content-Language: en-US
From: Jeremy Dean Clifton <deaner92@yahoo.com>
In-Reply-To: <CABBYNZKvxQxWrwFDS413PDxR1MLP-QdpCi_CUBwoBd9WA6EFkQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/4/26 9:47 AM, Luiz Augusto von Dentz wrote:
 > Hi Jeremy,
 >
 > On Mon, Nov 30, 2026 at 5:19 PM Jeremy Dean Clifton 
<deaner92@yahoo.com> wrote:
 >> +               bt_dev_err_ratelimited(hdev, "Ignoring 
Authentication Complete for non-ACL handle 0x%4.4x",
 >> +                                      __le16_to_cpu(ev->handle));
 >
 > Bluetooth code shall still be within 80 columns.

Will fix in v2.

 > Netdev sashiko flagged that there are a couple more places where the
 > same logic shall be applied:
 >
 > 
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130221722.530577-1-deaner92%40yahoo.com

Thanks. v2 will apply the same link type check to the other BR/EDR-only
events, in hci_remote_features_evt() and hci_remote_ext_features_evt(),
through a small helper shared by the three handlers.

The same review also mentions Encryption Change and LE Key Refresh
Complete. Those events are valid on LE links, so a link type check does
not apply to them, and I am leaving them out of v2.


Jeremy
