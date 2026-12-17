Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534121;
	b=1i6hxWZyg9VPwuUtyHHOUJjbzwIwAKeg3fA60yLO+TCYfgIuD2K23mFKSy9ypVQvBc9I
	 AYcSW5VYedgEVTCiPX1Ta/O7g3Apn5sQV4qFBIJjIKfDLFttGTuXdtW6EaGlcnRTuoLuK
	 fPVQv6Y9PlDMhOPQrg9iQpo5ZZ6YKgsDNJ00tPfPQ2MmT1I29BoNHWKr8hQJll8Rx3HWI
	 dTQcKrsjnX++3DvZO73sEKmN/rC1cnwxl2KlG5jFVN/ZMN1U3jrYWFnzX5vhENfZQIiT6
	 d3cOTBWa3rYIhkoLCKgFCHKvO6syTlbZopvQTIItLRkt02oOAasto4y+tebccMEqKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534121;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
	b=OgZwtf73L8kL2hsjfzGlBmCFr1S4+7cWsF8O6g3wbEiMICdi7ivkY7B84u3aumpZXMNq
	 8LDr5auzqvNGAPGDew6iOuexzr3olVcjIIlnPliE7vR80v3YXdcOvO9favmDU6FDsu020
	 f9sE16guoTabfRxRpXHv3kpT0g9/Ji8fYcEOgg6ljZtqltnjQ2lPpdI+PzNiLA5W21bzK
	 7Avwwg7RxaYSEWzOoff7n6E62EWqWkmTSTVl+YWdZUkKdI7055Bb86KigisDtugbmMX2H
	 Yf8m1gB9abWUfIrWRJg+KsT5N6il8lXcTs2LZ9s9OQAUDXAnYSCPb2lkXdrBTCVvxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SECEZ0pT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="mHXNcSa/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66842606A33B
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 19:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66842606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SECEZ0pT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mHXNcSa/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797534120;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
	b=SECEZ0pTw5KTX0v3ve29MJDQ5Y/RArbTywA2cd8YSQrd6ApC04KHuitQ8AAU6r2BjcVusd
	TJuXgiYOhZ5DZNaz3af4+P8cLJZVA8C1XRP7L7jjW6srp0YruvWSi8u+RuaMJSmNt5rnSU
	jcsO9W+FUruyh2rm/8ade9s075aBu24=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-q9RdAXCcN6iLYD38BgDn5Q-1; Thu, 17 Dec 2026 19:01:56 +0000
X-MC-Unique: q9RdAXCcN6iLYD38BgDn5Q-1
X-Mimecast-MFC-AGG-ID: q9RdAXCcN6iLYD38BgDn5Q_1797534115
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a7c864000eso782108f8f.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797534115; x=1798138915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
        b=mHXNcSa/JkY5nqY8FJSYCyS8RZhcbhnSAPTkFovXLrbYtBRzwlCNGVkwLrLUXujjs7
         uG1NmtT/CwO8/Gxw2sLnytz8MeGIyIRZeP4r6kCLRK6TkUUeVia/71fXHev2f5VK4fts
         d9Qx2GHP6u7XEQ50Xg+IAMxbDwMacrDdaOLJ1D7YVChqWjo9zr5Ti0XA2FH80c4Wnazv
         U8cvTAdprVbwqdxpjCEWbItclLWhjoQG8cZL0t5nhrN9Lzgqlw0ztBcOSUCXXE6Fr5Dy
         yw9ZBlBJxYy1IL8GNQc1EPqaTwAtuR/h2Av0oG9vV6LSnSGHXPpRCjNMwV35G1m9EPww
         x0Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534115; x=1798138915;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
        b=JpGsd1LdHJ/MFf0xb4BKXsDDm+QTx7ORdLjq+tZpa80mjhalxJaUZ2+kPrAwTSraJR
         Fb0mydh3uMdsawznhPhS6mOfnyjeUooWisDVxE+c0hZgikILNHASIpp8WxEVa5CotUeO
         MoBRU9VLHc0s0SpqTH5ggyrpfpzS/c0w1WXoZRDDMYeVye/DuzsEQE5kp91Uk/xDOyPu
         eW6dpHsM0blTbU4noQDex+ArA80VA1pAgV918JuC3mJ62HrtdGouTyx0rpVEZz5DOa8p
         1bKSIJSMnUfoJNxceZsvAnU7Kz50KDr7RzyhhsmgiLQb6yZC0SP+qdYqXrTwrCd4zO21
         WqyQ==
X-Forwarded-Encrypted: i=1; AL+hErH4fTITcazEcdRuKOvfa7qyKImIzp6fSQYYy6Y43sWs9vnhhLydumXHgh5x6gKVa2Lbkf7UUGVuLmd14AxnGm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWlkwKNUInl6XPc65wQDR0fnAFoPzun4VokXPNAzXLE0+rb6mr
	AjFgqpWL8NoaU7d0tVvWE4xqOzOTpcpeRXY34mjhXen4nsm7TU233pfw62t1ILZqJVU2J4W41dT
	4q4yrkLIoovwzkFXod3E0AQY5cjvSsY7HIJe7WqZihA1vlmUOa7x/gKWaDpNWZFvhfOnnSA==
X-Gm-Gg: AZFdTZdp3WyokJJfZfYXUvl1CatcV7fUt72rLqiiNUCNdx670hy8GU02EbMIgt1dAwR
	YF4aRF3iFt+yHTpIz44FZEfiaOdYthmSW8ILs6/LY1drUs0GVOROr7LGCj3s1JAFQ4ILbjpPsmH
	uc34jTSf/bqtTj3onjAUKaEc+hJYvso+Oh3DFZvTIfP7SBWWwieis8FuF+YVAlDHaPzzTebU5sH
	EO3xbX7gsbhU3D3UEs1P3FGAr3BDhfZFnNylmMjSSoIr3nzU42a4+4v3gR7EKqPnFdZXmWo1WDb
	//gHbay41ctt3ttwhWUEVXq1VQae41hbbghd9JOuQA1UdEHDegZe9z5gp2AjS0bJCEOXAxtfzj5
	HsApgwkLfZHH2qiWsHK8awhhzSVZusz+c8eQY9pAw47eW5KdAd5hN7A3gF03IfWwXsw6qzCCRKH
	qzeJWPOZCmkoPLoq8QpLgPdFWvWZWwebgcNR/BH+i+ZtTOSiz1PPQE/UM=
X-Received: by 2002:a05:6000:40cc:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4ec1c92bb30mr5546838f8f.17.1797534114674;
        Thu, 17 Dec 2026 11:01:54 -0800 (PST)
X-Received: by 2002:a05:6000:40cc:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4ec1c92bb30mr5546778f8f.17.1797534114173;
        Thu, 17 Dec 2026 11:01:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm3867245f8f.1.2026.12.17.11.01.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:01:53 -0800 (PST)
Message-ID: <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com>
Date: Thu, 17 Dec 2026 20:01:52 +0100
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
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
 regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
 Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
 <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Thu, Dec 17, 2026 at 1:37 PM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> Hi Luiz,
>>
>> On 12/16/26 03:31, Zijun Hu wrote:
>>> Broken HFP over HCI data path is also reported for the Intel btusb
>>> controller 8087:0a2a
>>>
>>> Core spec requires [Input|Output]_Transport_Unit_Size of
>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
>>>
>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
>>> controller.
>>>
>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
>>> Cc: stable@vger.kernel.org
>>> Cc: regressions@lists.linux.dev
>>> Cc: Kiran K <kiran.k@intel.com>
>>> Reported-by: Adam Reeve <adreeve@gmail.com>
>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
>> This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
>> right now, do you have any objections if we pick the fix directly in the net tree,
>> with your ack?
> 
> Ack, please go ahead and pick this one. I assume the one from the
> Fixes tag has also been merged for 7.4, right?
BTW the fix does not apply cleanly to net, because we don't have:

	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
					     BTUSB_BROKEN_HCI_TU_SIZE },
//                                          this ^^^^
	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
						     BTUSB_BROKEN_HCI_TU_SIZE |
// 						and this ^^^

are that somewhat related fixes or we can ignore?

Thanks,

Paolo
