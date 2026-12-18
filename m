Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627505;
	b=NMfU3YafQfo74pkDjPngHKHBz+s8d4yZTHSwPyPnSAOt8MTuN4RvMy7MwHqd5rQIs6ZH
	 EqkMYax0P6j7j2CFxcrK2xBgJjzJ7XqyeRC9PPrVgH6TTB0PPeD9m3gYKCeIboRXyXUiP
	 gYN3pp7nkHtwzVqYm/+wqTYk1qCniYrPDtDctZOmuCbfdud54h0V3Zj6BKtGmtI3hp34A
	 nYMwqvWyPvsb4OUg0TvjFY8SFiW+vXmc5yudkj48FVe+XCfOmhoK0L6mEzrtUeBR1y71x
	 3niOV8BYOaanb6XJ7CpJwJB5gdtpczA5HUMAjFi13/kET9lmks1oH1m69a382dEvzTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wMndGSzS80PlGhnWHCE226IU76L+0nCQP/SVqSKhPT4=;
	b=Ukbqa2JjdmaCpjfmLjR8gdGHBtjEPBIE41PAPGsTRVdc/GLsJ2rQEwv6MlO2ma9IbZ+r
	 3tSazPoWxbWAw0dSS/eNaCivTyjDEXXclGb9ZWTIp/Pi6D6I+tGN1IErACEAigevYkby6
	 7eL8HCOKf7Tv7Jb3b401pAwxJSsyxvnc0NBJcWF7wKEZ2X7sFBP6xNRWmvUK4wKgDJrPb
	 +53J+ljCowGMxBZMIGTIYcPRutOKPyG18PqoeH7POb5v2lWdL0CBRgqoM3Wh8bRCjNgVg
	 8iZ1IFklGbW6aammXkF5IW4Ci2XzC3DSUm87cia491KVISz9aH17H2baS7fMTPfa6RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUhPBSIs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB966606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 20:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB966606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUhPBSIs
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5f67966adso22341657b3.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:58:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797627503; cv=none;
        d=google.com; s=arc-20260327;
        b=HdKA49aU08KMpgYqa4SKhGgfsz77jxOKq041jBDvP4NTcac6INlyrt7mJFSn7dx4vU
         mlH7BS+zQeD6ytZrdXYZSKwKeanIS2uLUQNQMxTckvpWl6AuRP6JjBGhz6kXm/yh1DBD
         czrhR4qju8CafrzeAy4QfingO5NcYSuoXzxlpxxxQ903Ul1a2sFdsj0dmY9JROmdv2ou
         XNMBs+Wr0VrZKEpiksZeCl3Hr2cVZ1bV55AE82lQy6tMUOGXd462uS7Hhkg17h0sOXwO
         6STifWsfgNz5kAIsMOwBq/iNCLcfwcb3XJlDFI4QtaZR6EAVryWjWw87emsVSR19ca9Z
         IcfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wMndGSzS80PlGhnWHCE226IU76L+0nCQP/SVqSKhPT4=;
        fh=X+KmNArOfYORp356E29TxJJrZhEgG9cpwoMJ1RlmCck=;
        b=hl/83HrayntvBwxmVAzU3HUYpFf+CdF09K8F0FYvAKYTfpHG4Lg/PxWSz4bH7rWOYy
         /vUy4qahsZez4ZAUBMKZzCqsIYWT30fRsSMLin9+dR1rKFUjkWH1L7wARQYAM8XGYLK6
         /CCLyiXcNvMtNbxzfAl9uPuX4lbUP0M9nYIIgmpCFt27Fu5ZP8wSzoU5yvwUE2G62Eip
         43rlcF4pA7tGDkNeFAY3Qq5DUT7GkQagX+3eZv3pz44k3fJiksGbllzg3fwxuGKoIQJ6
         V/MUTr/xCtLHivVuPmld3DBxtSAN3NBhhxg/q/ypZQCmcQlQIco+lIt/LM5Vf6Tz0QLC
         Ae+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627503; x=1798232303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wMndGSzS80PlGhnWHCE226IU76L+0nCQP/SVqSKhPT4=;
        b=CUhPBSIsNbWX+t6AxmOtIZmEVvwUdsoJpxA1muudfHLORjLERu8wB+X2GTGtWfxiZ3
         1x+4MHE6Rg+i7e+f94l3mkcdgB5vZnrfK8hwgxFta4onFdJNcwP0ucbVYDf5FmL6iDM5
         XBl78jsGx2xJ21geAuctZxOX6Lgs0zXLBOCs2Ho/2wtqhuhxxn6EEjsQBHzOvhXD5RKQ
         Lk2mbnOyRLoyEmeBUSdrlXJeX9i1C/oqIG2BfZKzr12jdNyh9e2UrB5NAkfoeRs/kxqn
         tL4elytuElufjQnuYXjysH2k08P3qz6Fwba4qH7YzicpjBsSjBNAxO8hR4LsPbTMUwNu
         ueiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627503; x=1798232303;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMndGSzS80PlGhnWHCE226IU76L+0nCQP/SVqSKhPT4=;
        b=BIjFypOpTQLS4d9+lLznYixsFoM1Qzs0QbPaZ4X97CNhKUsNQV4ksovfio9EPyT2Vk
         4jkOud6nu37nTnh0v8zumyE7or7NJWL5CqbqRa3ZU6N//esJ4U1iQIHZQpVgebYiEzKM
         RMTNdTenB9cywgSz7pSUfIrHamNlWqmofmJ31MQ+N/3cUVUfU2KNkYgl0F/7vVzO7E+z
         iBZoDOetRWNPLz8DKxW6KxEbiAvU+a/3FtbEc4TxgSjL1dF/m/pSfibuGUhigxS9F+t8
         3dVBIvZzrsAWL895BrmQ5HUr2V+u8d49jad8zSNCx16t2LcvvjKwJ4bgeoN51mGbG9Mx
         DT/A==
X-Forwarded-Encrypted: i=1; AL+hErH4sDkZPl0cOpWEt26Z/iS3ExfZunHsJLFZOiahcTfbblRC1tvcF3YKuI+XYKTge6AwZsZ548gEXx56r96IfSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo7SuQZ6uJOfIXnULLEum/BgeC0C1E2HUCA8zq/5CDxK0TTm3S
	PANEoxQv1Fu3a0/YK+0mziiaIt6ttxEaLxESXPbcrB6NK0kArMyNeYm2DJMKt4AL/JPfsPdv/p3
	/N0Okxwi5+E1v60vFu6VMrgdzeHXybxY=
X-Gm-Gg: AZFdTZcpfwecEDCMbgOs8K8BX5ryuLdVFdUcN2QRPvd2ZQksjWjIRK2xBTScg3fUCY1
	XVSt6llH44eDN8X9sFaQPPO8n0EpUGG7L1FAIQHH1Co4HDl0nEXvim4mx+0CSomG1/8QZsFH2NA
	pZdib31VevxbESyUyJ91I/CC+kh7EqLjybjybGQwhGcdYYdQ71Nm/mkja628iVwCXr2WjywqlRu
	UtOH7bJw68j/HgRbTQ5iTl8o9v8yFgRo5RnQjfQKDQsTQuFJ8S02i5fySLmBGptAdfXTLsxMLvg
	zGjrlKI921w/nZSjush7ZWj1dCYg2FrOerIZa8D1QTDCl09ETfohqRLDP67mmoKkY7dIc+s5hKY
	0DfldivHclqhH9j0OOgeJYWVRGMovl3YLG2jmH3ytVINz+PzfT6Y1H1SEcWrLaHhIl7YMe3v/lr
	IaAZAiuM59/JS4tRmng4OZCZOozYoFIjgxTGj/++GaBybWqOxXcqRelaBY22D55z5BcO3ve7Gik
	7geoA==
X-Received: by 2002:a05:690e:1189:b0:67e:5b4:bc41 with SMTP id
 956f58d0204a3-680bd5d8f32mr3071889d50.63.1797627502758; Fri, 18 Dec 2026
 12:58:22 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218180609.52-1-deepspace185@gmail.com> <20261218180609.52-2-deepspace185@gmail.com>
In-Reply-To: <20261218180609.52-2-deepspace185@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 18 Dec 2026 15:58:10 -0500
X-Gm-Features: Aa3M54pZIMaa37ZIyka0JXaoD0sS249qP51d1wG682CSPEJH18MSYfG0-dE61q4
Message-ID: <CABBYNZ+fB9Mc+yOu7PQK0DRzRLuazf5n-CFAzihcqy5N6H7_xA@mail.gmail.com>
Subject: Re: [RFC net-next 1/7] net: skbuff: bound typed reads and pulls to
 the linear head
To: Jishnav Somisetty <deepspace185@gmail.com>
Cc: netdev@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Harald Welte <laforge@gnumonks.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-bluetooth@vger.kernel.org, 
	osmocom-net-gprs@lists.osmocom.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 1:08=E2=80=AFPM Jishnav Somisetty
<deepspace185@gmail.com> wrote:
>
> The total length of an skb includes fragments. A direct pointer at
> skb->data can only cover bytes in the linear head. Check that length
> before calling __skb_pull(), so a failed request leaves the skb alone.
> Check the full size_t rather than truncating it to the width used to
> advance the data pointer.
>
> Add skb_peek_data_as() and skb_pull_data_as() for fixed-size objects.
> Both use the requested type for the size and the read-only result.
> The former reuses skb_pointer_if_linear(), taking a size_t length to
> avoid narrowing sizeof(). Neither operation implicitly copies data
> or makes fragments linear.
>
> Exercise both operations in net_core KUnit tests. Split an Ethernet
> header at every byte boundary while keeping the same total length.
> Check the data pointer, tail and fragment accounting. Also exercise
> offsets, exact fits, zero length, oversized requests and result types.
>
> OpenAI Codex (GPT-6) drafted this patch and commit message as part
> of a request to implement and test a cross-subsystem hardening change.
>
> Link: https://github.com/KSPP/linux/issues/140
> Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
> ---
>  include/linux/skbuff.h | 35 +++++++++++++++-
>  net/core/net_test.c    | 94 ++++++++++++++++++++++++++++++++++++++++++
>  net/core/skbuff.c      | 12 +++---
>  3 files changed, 132 insertions(+), 9 deletions(-)
>
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7..76acaad53 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -4380,16 +4380,47 @@ skb_header_pointer_careful(const struct sk_buff *=
skb, int offset,
>  }
>
>  static inline void * __must_check
> -skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
> +skb_pointer_if_linear(const struct sk_buff *skb, int offset, size_t len)
>  {
>         unsigned int uoffset =3D (unsigned int)offset;
>
>         if (likely(uoffset <=3D skb_headlen(skb) &&
> -                  (unsigned int)len <=3D skb_headlen(skb) - uoffset))
> +                  len <=3D skb_headlen(skb) - uoffset))
>                 return skb->data + offset;
>         return NULL;
>  }
>
> +/**
> + * skb_peek_data_as - read a fixed-size object at the start of an skb
> + * @skb: buffer to inspect
> + * @type: type of the object, e.g. struct ethhdr
> + *
> + * Return: A read-only pointer to the object if it is entirely in the li=
near
> + * head, or %NULL. The skb is not modified. Use skb_header_pointer() if =
a
> + * copy from fragments is acceptable.
> + *
> + * The caller is responsible for alignment and for checking any variable
> + * length data following the object. Reload the pointer after operations
> + * that can move the data.
> + */
> +#define skb_peek_data_as(skb, type) \
> +       ((const type *)skb_pointer_if_linear((skb), 0, sizeof(type)))
> +
> +/**
> + * skb_pull_data_as - consume a fixed-size object at the start of an skb
> + * @skb: buffer to consume from
> + * @type: type of the object, e.g. struct ethhdr
> + *
> + * As for skb_peek_data_as(), the entire object must be in the linear he=
ad.
> + * The same alignment and variable length constraints apply.
> + *
> + * Return: A read-only pointer to the original object, now in the headro=
om,
> + * or %NULL without changing the skb. A subsequent push can overwrite th=
e
> + * object.
> + */
> +#define skb_pull_data_as(skb, type) \
> +       ((const type *)skb_pull_data((skb), sizeof(type)))

Why not just skb_pull_obj?

>  /**
>   *     skb_needs_linearize - check if we need to linearize a given skb
>   *                           depending on the given device features.
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 80b41a2b6..0108168b7 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -4,6 +4,7 @@
>
>  /* GSO */
>
> +#include <linux/if_ether.h>
>  #include <linux/skbuff.h>
>  #include <net/gso.h>
>
> @@ -1928,7 +1929,100 @@ static void alloc_skb_with_frags_test_tail(struct=
 kunit *test)
>         kfree_skb(skb);
>  }
>
> +static void skb_data_as_test_linear(struct kunit *test)
> +{
> +       const struct ethhdr *peek, *pull;
> +       struct sk_buff *skb;
> +       u8 *data;
> +
> +       static_assert(__same_type(skb_peek_data_as(skb, struct ethhdr),
> +                                 const struct ethhdr *));
> +       static_assert(__same_type(skb_pull_data_as(skb, struct ethhdr),
> +                                 const struct ethhdr *));
> +
> +       skb =3D alloc_skb(ETH_HLEN + 1, GFP_KERNEL);
> +       KUNIT_ASSERT_NOT_NULL(test, skb);
> +       skb_reserve(skb, 1);
> +       data =3D skb_put_zero(skb, ETH_HLEN - 1);
> +
> +       KUNIT_EXPECT_PTR_EQ(test, skb_peek_data_as(skb, struct ethhdr), N=
ULL);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, struct ethhdr), N=
ULL);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, 0), data);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, SIZE_MAX), NULL);
> +       if (sizeof(size_t) > sizeof(unsigned int)) {
> +               size_t len =3D (size_t)UINT_MAX + 1;
> +
> +               KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 0, l=
en), NULL);
> +               KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, len), NULL);
> +       }
> +       KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
> +       KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN - 1);
> +
> +       skb_put_u8(skb, 0);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 1, ETH_HLEN =
- 1),
> +                           data + 1);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 1, ETH_HLEN)=
, NULL);
> +
> +       peek =3D skb_peek_data_as(skb, struct ethhdr);
> +       KUNIT_EXPECT_PTR_EQ(test, peek, (const struct ethhdr *)data);
> +       KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
> +       KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN);
> +       pull =3D skb_pull_data_as(skb, struct ethhdr);
> +       KUNIT_EXPECT_PTR_EQ(test, pull, peek);
> +       KUNIT_EXPECT_PTR_EQ(test, skb->data, data + ETH_HLEN);
> +       KUNIT_EXPECT_EQ(test, skb->len, 0);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, u8), NULL);
> +
> +       kfree_skb(skb);
> +}
> +
> +static void skb_data_as_test_frags(struct kunit *test)
> +{
> +       unsigned int i;
> +
> +       /* The total length always covers an Ethernet header plus one byt=
e.
> +        * Only the last split puts the complete header in the linear hea=
d.
> +        */
> +       for (i =3D 0; i <=3D ETH_HLEN; i++) {
> +               unsigned int pulled =3D i =3D=3D ETH_HLEN ? ETH_HLEN : 0;
> +               unsigned int frag_len =3D ETH_HLEN + 1 - i;
> +               const struct ethhdr *expected;
> +               struct sk_buff *skb;
> +               struct page *page;
> +               u8 *data, *tail;
> +
> +               skb =3D alloc_skb(ETH_HLEN, GFP_KERNEL);
> +               KUNIT_ASSERT_NOT_NULL(test, skb);
> +               page =3D alloc_page(GFP_KERNEL | __GFP_ZERO);
> +               if (!page) {
> +                       kfree_skb(skb);
> +                       KUNIT_FAIL(test, "Failed to allocate fragment");
> +                       return;
> +               }
> +
> +               data =3D skb_put_zero(skb, i);
> +               tail =3D skb_tail_pointer(skb);
> +               skb_add_rx_frag(skb, 0, page, 0, frag_len, PAGE_SIZE);
> +               expected =3D pulled ? (const struct ethhdr *)data : NULL;
> +
> +               KUNIT_EXPECT_PTR_EQ(test, skb_peek_data_as(skb, struct et=
hhdr),
> +                                   expected);
> +               KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
> +               KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1);
> +               KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, struct et=
hhdr),
> +                                   expected);
> +               KUNIT_EXPECT_PTR_EQ(test, skb->data, data + pulled);
> +               KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1 - pulled);
> +               KUNIT_EXPECT_EQ(test, skb->data_len, frag_len);
> +               KUNIT_EXPECT_PTR_EQ(test, skb_tail_pointer(skb), tail);
> +               KUNIT_EXPECT_EQ(test, skb_shinfo(skb)->nr_frags, 1);
> +               kfree_skb(skb);
> +       }
> +}
> +
>  static struct kunit_case net_test_cases[] =3D {
> +       KUNIT_CASE(skb_data_as_test_linear),
> +       KUNIT_CASE(skb_data_as_test_frags),
>         KUNIT_CASE(alloc_skb_with_frags_test_tail),
>         KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
>         KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 074058636..dddbdfdef 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -2790,20 +2790,18 @@ EXPORT_SYMBOL(skb_pull);
>   *     @skb: buffer to use
>   *     @len: amount of data to remove
>   *
> - *     This function removes data from the start of a buffer, returning
> - *     the memory to the headroom. A pointer to the original data in the=
 buffer
> - *     is returned after checking if there is enough data to pull. Once =
the
> - *     data has been pulled future pushes will overwrite the old data.
> + *     Return: A pointer to the original data, or %NULL without changing
> + *     the buffer if @len exceeds the linear head length. The data is
> + *     returned to the headroom and may be overwritten by future pushes.
>   */
>  void *skb_pull_data(struct sk_buff *skb, size_t len)
>  {
>         void *data =3D skb->data;
>
> -       if (skb->len < len)
> +       if (unlikely(len > skb_headlen(skb)))
>                 return NULL;
>
> -       skb_pull(skb, len);
> -
> +       __skb_pull(skb, len);
>         return data;
>  }
>  EXPORT_SYMBOL(skb_pull_data);
> --
> 2.43.0
>


--=20
Luiz Augusto von Dentz
