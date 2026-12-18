Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564816;
	b=JVD1fFi5OHr/ADN+OHN3mYu4+1OMo6KuEK3h5gqRXckykKbjqYpHoPprHqsJ/Gkjc4vD
	 Si7qPCrG6wLAILUu8PRGr+rZfcmVmKbCkzSB6lF7tHA+xa7fCvah1WNKeCzt+xZhgteyk
	 /YoCK3dwcNYQZ2BfSr73Fn8dhanLr6G0nbd5Yw/csQerWJ/7/AswJhnBr7yCRGavaJsI1
	 FC+in66v4aiShQZSfKbLdAgRuYvtLyb9uI0XuZPfyfpadQ6vSOtMiy18yIDI4O1KQVbJs
	 mATTAij821CXtJdRGpv1wLBcSfIqr/d0e7m69/AFhwww9wzUZDFLtTl5MPMzDV2iB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
	b=4yriUMPE+4Rgl3No6U6i/DXadRzcjt5RYAuuIMdFdTrEcNBtszxnRvkRDQXiY6Xkyr78
	 BDb3n89eLdnqU7I5+W9lQmkspaA0nZ28JqpofuDweXQKmblG7+pYP+j6t+lx2aqFK5Gkn
	 0ATBDskN3a4URdaOKI9Zd+thMepfoPBcIVOUGCNT6TxzqgCy+hKNoN9z+tz21X919PYvg
	 JBuCvLgaaf1L79zIigt+fkiLyNtmJnkBkhFAVjVJ+B7WItv6cKWjD0DDtUELIjk/8Rm7F
	 r+cM0kDSoV8No5Ph9K0pHvpBS/N7+NqO8j4pJrjsI24YBHYTsIHaBkzVmXrKiOgIH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7Z2J0mj;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A19606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 03:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7Z2J0mj
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so97474a91.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 19:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564816; x=1798169616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
        b=M7Z2J0mjO/iYYYklj3AnI7gu7m8K9KH8IgUESKXAdIQ7cDosCk/jSEMu89ih2kjj2z
         pHCXlkqdQQExpZHoxCjtOGIpbM9ky34fXQXwuz09DaS9cQFeaE+S1i0EAnaRnFI9YWMK
         dU/wS8PWSpc8+rMCdGYZUFJcVtYyEvCaja0sd3VWNuukHz4jzQX2YYQdrChlbif35fEI
         qQoQDc7LKtN9AduYYvRMZq3JYzbqUUgM+RbH621YPxxUd0P/Vq0fNr4GlrNrbRnbyVhb
         lTYAk4eplDRR50X/m0PGspL9nkuQl7sKdKl2n0bsPiBBSg3eqGMQeCvES3MPlHjXAifd
         hnyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564816; x=1798169616;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
        b=tRbl7VYrEXNn6seunAC+FJH+ROgj53KznpUYJTgD17HTm4pbinKj+E7ONv78oSEVir
         uab1FrTyEVprRx55OVEKmH1UGwmU8KgyQpnfu8cONsRxany1y2sOdIeNvJbmVTqG3eQ0
         9PjIA+nMVxG6w2g9xceikyG5Kqpbqj6Y6jpIp+KicU16wgluJQLSgl1Le66t08grH925
         kEd/ImRsbkMOUcVppmu0Z/o1RVHHCidysIPevfbI22VCF3VSYN2fk5WrYKyMjHXLUrBp
         j7CQvJRdPPEUaZi3yrtOseDYQnhOUsitWh5lINCHE/pSY5oqqQD4SgvQahvJGkSRPbUD
         FJ9A==
X-Gm-Message-State: AB4q+uHfh07q78O7k1V7I7EARUtxr5LlUJecPCK56Rq16J2FCloYlFPb
	D+YwLs1DfyF64hCDuXlI9JW39hnRkskRcaWoxI4BAheT0vVEsWmoljQc
X-Gm-Gg: AZFdTZeC5nWSMGxvLGXJE6ELK3m6p5S9SpX/vyF2KpuWAs7WWa5QBd8LYjozDO2Efdk
	oGtE/EZuEbpOjSFl7WLtYb9UyC905nQXxHSwrit2VX/6Hxfq9GR1om6V8efn5GHvyEwQrapJSBE
	Dc4zjBSYr/B/MDzB0a8pRBkrQR39M/fFpPGnJC4MfKFwTIY1Xz6qK3Gh6vUB6p73F/MxMAjpLog
	VdD/eg5nsW4UaqX4LYxOQBgHKweZQW4+5+tRHpKrxKnRp8Q0kJM6Iz8D34IF/fRoSwRsezvWS+u
	ZBVGm6jO0a36ZYAP9qtkojQ0WCWDVpt3vskCVN3cAMqGTS72MX+UTNYnoJuybuqmMKIPRoNvmjw
	WHOB8U+duLrJizIHfkj+DkqFFfMDnLbeDMSJYtC5hKX0zCMMi2ag2gVoge/5jdTK1T53Wr14AEY
	+LWZz6kaFgIHESVP3UV9+Sh2QNUGQKDQJ8y9t9dZD0IvTqCEdv6CphyrOxgAcZKg0KUZFROET1a
	LAIld+FsjmQ5YZX4Ia1JOl0OnbPSsOcc1pigLi4WccodXOX5E2f/UAxiczw8eA0Qcrp7WOwubYE
	7VLPPn7fzqRNXqo+u+J2ukjoF7TRZhNcxRVapyYIwMxZdTAKnhaKGz+B5vN2C3qZUa5Eyz6Hs90
	IGg+qGoKVIs14Xz09SXKjRs6t
X-Received: by 2002:a17:90b:3b49:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b96fac3cd3mr2218621a91.6.1797564815798;
        Thu, 17 Dec 2026 19:33:35 -0800 (PST)
Received: from reply.eml ([139.226.0.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm19589732a91.15.2026.12.17.19.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:33:35 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
    netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org,
    Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Fri, 18 Dec 2026 11:33:13 +0800
Message-ID: <20261218113313.266992-rreply-miquel-xuyuqiabc@gmail.com>
In-Reply-To: <87h5gbdg78.fsf@bootlin.com>
References: <cover.1797519720.git.xuyuqiabc@gmail.com> <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com> <87sdzvdi3t.fsf@bootlin.com> <87h5gbdg78.fsf@bootlin.com>
Subject: Re: [PATCH net 1/1] 6lowpan: validate the headers used by IPHC
 compression
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Miquel,

Thanks for the review.

> That is too long. Write it yourself.

You're right, it is too long.  I will rewrite it concisely for v2.

> That cannot be a real list. Trim it down please.

You're right.  I will keep only the two commits that introduced the
unchecked accesses:

Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")

I will also drop the Bluetooth IPv6 header validation hunk, because
bluetooth-next already has c779b53b14e4c ("Bluetooth: 6lowpan: Validate
IPv6 header length in setup_header()") with the same check.  v2 will keep
only the lowpan_header_compress() error propagation there.

> We need individuals identities because there are rights attached to the
> contributions.

The report came from an AI-assisted static analysis at Nebusec, not from
an individual, so I will drop Reported-by: Vega in v2 rather than put a
non-existent person there.  Nebusec is at https://nebusec.ai/ and the
finding is tracked at https://bugtracker.nebusec.ai/f/10805.  The AI
assistance is recorded by the Assisted-by tag, and my Signed-off-by
covers my contribution after verifying and testing the patch.

> This cannot happen, can it? ...

You're right, the negative case cannot occur on these TX paths.  v2 will
drop those negative checks.

> How has this worked since the beginning? ...

On the regular IPv6 TX path the offset is always 0, so the accounting
change is a no-op there.  It only differs for AF_PACKET SOCK_RAW:
packet_snd() resets the network header, then moves data back by
hard_header_len (40 bytes for a lowpan device) with skb_reserve();
because the frame is at least hard_header_len + sizeof(struct ipv6hdr),
the network header is not reset again.  Thus lowpan_xmit() reaches
lowpan_header_compress() with data 40 bytes before the network header.
The QEMU test as root (CAP_NET_ADMIN/CAP_NET_RAW) logs:

  DBGENTRY len=80 data_len=0 headlen=80 th=136 nh=96
  UDP header: can't compress
  header len 41 skb 73

So it is not reachable through the regular IPv6 TX path, but it is
reachable through AF_PACKET SOCK_RAW.

Thanks,
Yuqi
