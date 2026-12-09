Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802683;
	b=qjZKloqh9zxXtwLKGTlyGFFJZ/DWaiuve4YdV1KYVWujFsdQxtpMoAs0dD1E4v5codnH
	 dqWORg5tMP8wk3JsXFVHL+tHcyG/P2OwAz8Ff55J1ucd14QjMNn2zj2dNSwR9DvqSqRqY
	 5apjGFHzFE7xkBKol1yDnq4mT2nTg9+LpJz3wzDHZIWohnoKUIH3m2pwTenJmpU2zmaFa
	 y9+hhof8Pkbotk0VUdjskj1NFb14ZbttonN5abUejweoCEMZJ9mB2kXwO5e3KA9krG6qu
	 CcGUUdbjStII+3joLT2MbNCM70TGNmwzKeiUzYtDFIg0DGL/DEBz5bMVsKxSdXcf2IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802683;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aGrL5eH1S3Xnj9V3X94kfXMHh1clFn6VQuTacvZ12eM=;
	b=r8FDVQGM2dP6GA7yzFz1n1U3PTw5OEA1pQLl3ldADj6UOJKnrzZc0sGG5AdEio6vXdPV
	 4NabZzVr3zhwvjXh3Xl7MAPXU3lBRO0o31zQiXf8UYrBm8wr21EnnRqnQ96TLnsZb91Wf
	 scjB0qNfzXnxZ+yvqLLjVIE7RiT/hlH4akDE0BsNsyw1HTVMz8IuX1o7ZII55nZC0l5Fq
	 iIB/+1DxhX2PQb4hCFwq2k4k/DF0HWIAmKGF80WCaYPxj9Ftrywkda6pHZ23eB+zVYQFY
	 5d5A3SFP1JE84gv0AV7Ggt5ol/BXXAZVqdq0A11v0x80hHHABBVz0g8wMRK3Dsx2u6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b8x9Jfnc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EZAaRv6x;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E57606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 07:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b8x9Jfnc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EZAaRv6x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796802682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aGrL5eH1S3Xnj9V3X94kfXMHh1clFn6VQuTacvZ12eM=;
	b=b8x9JfncIRciJ7y1YjTKoZWZAR0oHUTLOcHcB3+gpyupKox5LGF9n9vp7mOwc97jcAkZX6
	4QkBKQKMvjMBY5Vikymvujh0HoFWJ1j42ToYKoVZKqbnOJJ/Eq1RAQ4s6YdYJ9Ld6FP2Ux
	s1Xt+Mfyt4jAmion6dLr9F6E+5pkG+0=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-544-_6Al9X0HO-yxu6-9Ut7tpw-1; Wed, 9 Dec 2026 07:51:19 +0000
X-MC-Unique: _6Al9X0HO-yxu6-9Ut7tpw-1
X-Mimecast-MFC-AGG-ID: _6Al9X0HO-yxu6-9Ut7tpw_1796802679
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4923b9fdd43so584442f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 23:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796802678; x=1797407478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGrL5eH1S3Xnj9V3X94kfXMHh1clFn6VQuTacvZ12eM=;
        b=EZAaRv6xe63gBYrjrv2/OfrS0iVPIlNIsd166DKefLZoxGDYpTYwgwrdWlgsIv3+Hy
         PS/V0pMMfsd66VxsPtf0Y/V1OX5VSOjQmqrpUE+nAg1AU9o2L37tvDiITAYsucw2o8mz
         OW6HEmM7UeUAXdN2NYWjZ7eUMH3gj4y8LEzBwE2Os2UkWsF8IwyvUVlUwb/Awsa/U081
         idgCqmtZUKUxA6YGSnFnKo5cM4U6m+k5E2ktuRPgWO/7LaYRhQSW2JCZmXcdxYP4by5C
         jWQ6XGEBmrXbIouF10ysq6q7UJ792ANBLvhAPJDmAWzJdhWFIHMp2esY52v1waaHrp/T
         gXHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802678; x=1797407478;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aGrL5eH1S3Xnj9V3X94kfXMHh1clFn6VQuTacvZ12eM=;
        b=TSqPwu8HyC4Vy/H2dx02nJV2J1K7b827uNACqr1J7n3B4io/nezpohm4eTjFkwqohv
         Ydr5cN1CMXw38xFhHAazuOqNeg/clgRvn/A1Ym9xuUYTzsOC1w3DBxcWPeL5kcT74vJ1
         Ui7rFPrOkBzkYCO9nZSd0R39NBb8aTYWC3c9N/vy5FlXi67j18oOI+QAsHmZpxgDiLia
         lpg2IIdY1i8pD2/Y/Xyw9DcOn78exydl2Bn0bL2vHWyyEhQRDEbAmukbS/EDkXrzcA0P
         qkgOm9tnsjhzLXgihyw6BgnmZZ+UMBH1vdF50tLGJGgN3QgClPkK0PFaz1pDzer8JcA9
         fhbA==
X-Forwarded-Encrypted: i=1; AL+hErEFh56bJFXmemnWt4lPNhqT7+Ip0DAK1M41kHNrx2vstWbxkp6VxPud+ZXqelw0fnolcJ5cZCelKmlU33rrods=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2o/tIWMvKbgtN413nHWFWHZT9MOFPD6p2untcefOyYE4YjZfh
	H11jm/lcVouxMJLb9UY2XG++9k4wg/rdyudS731yawzgG0okw4tRp/PFSWBUOZBfnudXFZwY7AG
	3yAGmRRR841UHalYVbmPcCXwo+HL0qieeUfPo05RZbhfZQJdiQd8h+ReFBnZsEIrt05+sUg==
X-Gm-Gg: AZFdTZdvgASGnJ9fIzXR0RZCZ5d+i8blR/8YH0osGyqwS0+DFJfRUJVFkZs86WGjCN5
	8WFMaUM7hBKzZBTVaA01OJs3nUypuMi2FPmtLF8jjAqg173Javm2f486QZ6wJJElf4hFFgSY0aQ
	07T6DQl4hCwfhO3hiOBnyAU3I/atB4VCbwuZc2mQv+8A+pMLn9bY2ha/XqJSxFYU8LX/HhKfWAq
	Qwr8VKfiIg/8E6dWyA5KXyvt1Hc3W3zGf2XELtjFjwKZUSvM3kLX/UEuDFNF5Klk0tjWJ7aPfS3
	VM2gO/pnFjmCNqL5dKpGHK3EWycab3Z4RSgD3Nzc9Fx1APMGcyBn0zDQVPZzNc2IN6ITiizDlWs
	4wwaItthds5WQHgnb7Yp17TCdBfeFOmD+6cub1bs2R3YiBfcObqbhzuh6UmURiGwUfzGmf/qvrV
	Gy/wqFvClMZTudwtyZhvAg/WaVnWwcn+bRex7utImsKmU=
X-Received: by 2002:a05:6000:288b:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4e04888e953mr3344878f8f.31.1796802678436;
        Tue, 08 Dec 2026 23:51:18 -0800 (PST)
X-Received: by 2002:a05:6000:288b:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4e04888e953mr3344831f8f.31.1796802677962;
        Tue, 08 Dec 2026 23:51:17 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm4705532f8f.38.2026.12.08.23.51.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:51:17 -0800 (PST)
Message-ID: <bd017487-bc0c-4dba-a3ff-0742c05a304e@redhat.com>
Date: Wed, 9 Dec 2026 08:51:16 +0100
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
Subject: Re: [GIT PULL] bluetooth 2026-12-07
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261207195347.2245531-1-luiz.dentz@gmail.com>
 <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
 <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/8/26 16:20, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Tue, Dec 8, 2026 at 3:33 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> On 12/7/26 20:53, Luiz Augusto von Dentz wrote:
>>> The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d960a96:
>>>
>>>     Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access() (2026-11-20 10:57:23 -0500)
>>
>> It looks like there is something off? I already pulled 2026-11-30:
> 
> I guess this is just because I didn't update my local reference to
> net/main, but you can see below it is not included again in the list
> of changes.
> 
>> https://lore.kernel.org/netdev/179616300850.1032040.11187506973336952408.git-patchwork-notify@kernel.org/
>>
>> but it's included here. I guess git pull will handle that just fine,
>> but sounds a bit strange?
>>
>> Also this is quite large for rc7, is there anything that could be
>> postponed to net-next? i.e. lowpan issues present from day 1 and
>> triggered at device removal time could be candidates for that.
> 
> Yeah, well I included every patch with a Fixes tag. We could drop some
> or skip them and include them in the net-next branch, which I should
> be sending next.

I think it would be helpful it you could. If you can do that soon we
should still be able to hit tomorrow net PR.

>> Finally 'Assisted-by' tags are not required anymore and should be
>> actually be stripped. Definitely not a blocker, to be considered
>> only if this is going to be slimmed down.
> 
> Well I didn't bother removing them, so the question is: shall we
> reject them on the basis that 'Assisted-by' is no longer used? I
> believe that can be useful because I can adjust my response depending
> on whether the user is using AI tools or not. For example, I can
> decide whether to explain Sashiko's findings or just paste the Sashiko
> link without further explanation if the user is using AI tools.
Rejecting the patch entirely for such tag looks a bit too much, and
would probably cause more overhead.

I personally strip such tag when applying the patches. The script I use
defaults to edit the current patch commit message before applying it
locally, so it's pretty straight-forward - unless I forgot :-P

Thanks,

Paolo
