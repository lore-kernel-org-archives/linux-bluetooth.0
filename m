Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902371;
	b=4VeDGS1Z8w7kZQ4+i3k7YTHqXTNuBzgV2En7PcTdqKAJHCZzktAtp8a5qm62Wr0ubaWy
	 lsfqMvaGwgEMoOmdIStMhNh3xJOrV4yNIKzs7dVkYSFuG+THECb6MLvqfp0B8gndm1Y6S
	 5kyAF8++yIUu7Ape8O0WLrg+T10zZfTrfA8tJFA+qSKP7fgqCJJR/IXCujQbGAlW9bTda
	 llNgdwTNkIUxdg5RE8Lsri+f+FUXMUqosSPEXysQ6vMq8pch2YE0S0kVfFlM2ATCOw/h5
	 jjw6uql14RH7e1oMQraygLOiRBEzbcmJfJ1JgwM6BWe+YDtjNAliXUuOsmX3WQuD8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902371;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oufvx+hNAVjQmR1Bnnl7vVi+EDHjPLOIyveX48zPJRM=;
	b=pFuwr/htHZu+fs7tcT/VR6aAG9Zn/0BYcWZ/kdsupc7uw9YkSXf3z++Wgi2pUjRg755c
	 oI8y7XRHYITAXnegqPUTayuPPUW75SAVHc2mDuxtV3P37IjdQLd4jtuy2kgz72+zbFryk
	 lnTKMq3MbrQUaPr2BHPfE4Riglbj2UcdFt2ry7OrmmG6/Gjw1M2+9+3YP/RLjfImd3JO/
	 QmEO8bOzsa25OmjKdr4iwRDXE2z1UpYrlfPaJ7CVTpjMCPkY/07QCrfA7jRXE4SVHsQxz
	 pOo406GH4meu6EnxAGcmKSh3OeCJkCp+bk6nYfnwIWXjFxNS9VFyCVQwfpGxtDGHWxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmrBwqg9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLENaczX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E5E606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmrBwqg9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLENaczX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796902370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Oufvx+hNAVjQmR1Bnnl7vVi+EDHjPLOIyveX48zPJRM=;
	b=hmrBwqg9L7MN3qaMFRJq0v+BauimtafbGSZkttdAo563MNHGKoGy/sVLPlwsYcaF+Y9tSo
	ODQfeIfbNWPPhs1sNhQUXCPC48jKp5PwETl5ivNHSvBvT47Nbi1tL7oERTX1JVVILskD8g
	0xHhd9pvJpYzsLd7SvqpIK65nPxVl6o=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-252-UKce8UhlMOOcTp7whUPeqA-1; Thu, 10 Dec 2026 11:32:48 +0000
X-MC-Unique: UKce8UhlMOOcTp7whUPeqA-1
X-Mimecast-MFC-AGG-ID: UKce8UhlMOOcTp7whUPeqA_1796902367
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-492b5408dedso381299f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 03:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796902367; x=1797507167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oufvx+hNAVjQmR1Bnnl7vVi+EDHjPLOIyveX48zPJRM=;
        b=dLENaczXDgCmykK4a45YBtN3DgvNUuuPoZlmtC/tAQltwO+UqafLgJ3IxQGAJmYaC5
         uSb+dMXt05z3ScGqX/TdV+yz5vBKOBhFS4vGsP7zDCy2jt+mLSGG8QdK1zRTCGy7iU8F
         ydbuFes+9MqfbmL9GRXGcGunu9y1Fw+HBkRhXvUUL+HZSi5IuxUAIayF+JFz92pvhttH
         6cFSQK/+2OF7J/ugluA3srKQL99IQG/pZ8deCDntN7hs1dckNO86Wu1xwOWZzYBFGK9n
         okkK7gDOixH0xO/FWlwiKmkN+ECNYKciarEEw3AW5O3RruKJ7nNzrOREixFzRp1iuX31
         HQhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902367; x=1797507167;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oufvx+hNAVjQmR1Bnnl7vVi+EDHjPLOIyveX48zPJRM=;
        b=P3ZUBMUCpAoxtL+9yEhiAg/phnn7n5oGS3tvPzSx2b7i8ujqC5YRFOW5anOojSHDJN
         m1o+FW3Aoh11mrGLQlEPE1A/UJXuhIfb6ua7Fd7MrHFq5LKSKJ5uoiySrUhNOdTKm6sc
         oAgoY9crC9MC1U7ag1VR4zygfh1CpTxvU2hn+WwOB49YoWZdqNrv/0H2kdwax2VnxjS7
         z84l1c3cgjMkFh9JmVE7aUXhX8pw5ElTyAYhgSiwDyJzfQ6PFe5EyaNgLzkQXELW+TPB
         chblxRfN0WywkguiAhYjHdnxCXvdIx0t9M/LE+qLMXQx4ow6A6NqbaGtnI432wDv4ZPp
         vh/g==
X-Forwarded-Encrypted: i=1; AL+hErHIy4RJTPiBG4o1+IBI6hg5WKs8cLWAAEHQWRe3kAGSCckvg6kQeixi/hJazdo9DvIIvlLwbaRwRO0aAxdUXj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z81ffd/UEVP2wsXh+JRnPhyR8XeT5wpGT+fKl2wWBiVN2wpDxCl
	8S6O5hfnmdZboILiSuRHWvRx4kDUc9ohQ5lxgQLuq+7OrXDLyO3FlTWluORjxYbuLcuPCMMlAdZ
	5xtDS7KvbIykucFcOY5NZgeIydrnMoOEkzYvrTXHps8KcAGWKnP109aLCn24YlbayfWVZeQ==
X-Gm-Gg: AZFdTZcpzE3tBeVkkJNp0hxqxm8GeH/l8bMok2hkwSSQF+RcuQTVRWo8t/EPNp4Rv86
	Z7dvkPnjsHHlqswltJEHIbbh9ySgPxKC1AkuZW2QEQQeYMG1mUL/SWQUB9jKSqOLXJBUMAqzfoz
	2B3hqkgazg1FFTglpJJlEuPa99Othm0rb8huLbo7bK3568m9VmBKrZw7Lkg2I7XhmKUWWQ8lzd6
	pFmML6dZgOexEnjuk0nMPbcvk9fYNDqbXbEtsNqGJpmDTcii/APNF7+1ZUIYyTvEZDdvCxerDCL
	2mTalTyblhi1LpuROV51YIgfv5T2iVl/W3gdG7O8/JfMo6DkVQvjoMDos3HRyAUPt8+ddE+zx4Z
	99tjtUAYZFtP3qiNfOXPujxjmU5TLqlcjdfMJWZvbBy9w945hVPRl0+TyMr/SWHfYqdd2qUTEjg
	NomRQ1ccCOLXAonBZuJd1k2wNI5oTG8YBOLh0i2W6vGLKD
X-Received: by 2002:a05:600d:8:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bc1bddf790mr25076675e9.11.1796902366934;
        Thu, 10 Dec 2026 03:32:46 -0800 (PST)
X-Received: by 2002:a05:600d:8:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bc1bddf790mr25076315e9.11.1796902366487;
        Thu, 10 Dec 2026 03:32:46 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0a96bsm44099445e9.5.2026.12.10.03.32.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:32:45 -0800 (PST)
Message-ID: <bde750ac-a8cf-452f-9b20-7c918b3f6b90@redhat.com>
Date: Thu, 10 Dec 2026 12:32:44 +0100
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
From: Paolo Abeni <pabeni@redhat.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261207195347.2245531-1-luiz.dentz@gmail.com>
 <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
 <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
 <bd017487-bc0c-4dba-a3ff-0742c05a304e@redhat.com>
Content-Language: en-US
In-Reply-To: <bd017487-bc0c-4dba-a3ff-0742c05a304e@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/9/26 08:51, Paolo Abeni wrote:
> On 12/8/26 16:20, Luiz Augusto von Dentz wrote:
>> On Tue, Dec 8, 2026 at 3:33 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>> Also this is quite large for rc7, is there anything that could be
>>> postponed to net-next? i.e. lowpan issues present from day 1 and
>>> triggered at device removal time could be candidates for that.
>>
>> Yeah, well I included every patch with a Fixes tag. We could drop some
>> or skip them and include them in the net-next branch, which I should
>> be sending next.
> 
> I think it would be helpful it you could. If you can do that soon we
> should still be able to hit tomorrow net PR.

I see you moved some fixes into:

https://lore.kernel.org/netdev/20261207195347.2245531-1-luiz.dentz@gmail.com/

I guess a new iteration of this one is needed, right?

Thanks,

Paolo



