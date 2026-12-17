Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532669;
	b=CELf0zrvFYloGXyxP01NDTKaIR97Hd7z4VtMepDGjRDxngfYvWVC/sMbOwY73liIp6cn
	 sABSmvMea2RGJa+qv9z/TBmZ1wQNY7ktzgtctLoOmPFQwC0d9hxtPa3ZdE1gWgmkCwblu
	 A9r4n0cYiFjoxcjU9AIPTGa7YQJQ/WXDgTf8SGOsaC3QPLxYQb/cQNykbB1RQY2kLMYJ2
	 x1mugVdGYw0xOTUQz/ccbID9Yy7Yl/vFG1aRBmeLKge9yPv/SryVTbXlQRQ5vuRoFNIft
	 xDbG675tz/RWo5R0pXZ96cD/L+lKItZAn9gTzrAdxV12NSgFjesjebZIaEoMrRAEp0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532669;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
	b=BeY9ANSA66cpa3HOfP9XZLhtSIBus585QRTqYshxKBVIsbXZrH5WSM1J3U6uoJURaxxM
	 wwWzmGxMYb9zdbaXmH95g5OjL3Vlw0TTmLttC+hr+xAQ9z3c4g73D8UBLWwMJtP30Qs09
	 SHLtV+93Iz+XSUEV1LlsHeI0D7m52L8uWP+epmTVC0tIuZ5cfGL2ZHN4p0fZNkIKXlBYO
	 jxdggz7Ivln+RKz9fhl1E1ytmzHSeJyF4+5UU3XnPYaPbl+E8ayOONbM3r/wtanyahy9O
	 2AFXnsfns1t5Ykx0gYKaypbuWwxTnclrincZVpa7UD7eLuXWIYCBKJXTYmay+6baKpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EqjDtGBv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IDIb+C5I;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45B8606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EqjDtGBv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IDIb+C5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797532667;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
	b=EqjDtGBvb7+3q5LuQFdrAvBkPFpfjd6qJTpk2nbEMbNgA9+ShdaR6c9FCh6o90EdKETezT
	kqlN2lwLUvFMb90xTBcq5kykLJudsUoY90tDKvMOLkMZXmQUUHqCKmi2bitzWvaQdyw564
	dLQgitYzlUJPhwx7kAYjRK/EirGxt+A=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-82-yz4cr-pCMhGADZAo6J2sYQ-1; Thu, 17 Dec 2026 18:37:45 +0000
X-MC-Unique: yz4cr-pCMhGADZAo6J2sYQ-1
X-Mimecast-MFC-AGG-ID: yz4cr-pCMhGADZAo6J2sYQ_1797532665
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd98d7bcb3so9984715e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797532664; x=1798137464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
        b=IDIb+C5IxuPCIWvt4T8COFc8dxNWi1onScy7jGIh4/BIUu0mSE2TUSF8OzQuCf7eaT
         zAiS2MRYwTp3VY140lm3kYKvxf0YhG8WUfTtvFvH9Z/cTmq69kkemmJMbtw6GU97Sjyk
         Jc1A5qwrXY9Ee7JaeCSJ2GVzm7TMQXzUxV/hhxs5AKBldakiZpR0bJ3mqmz0lFCV+W8G
         mDfFKTDS3BqtuXooVYnuZ9EdIvexARj8bCl8yfLpTHh0POMpE7V4l7sDVyoWn4fbltTT
         VUnqTZu8mhm88zV2/FZtGhzIqJbvUigBvueACvMVD+/cG6aohGqvBmioK4dqLOPJWPLv
         /HsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532664; x=1798137464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
        b=GscB9h7izQNqw+l0ss++XJVgc9UIkBfPb5XtqAg19A39xgkAgG0svrvf2WTPDI308K
         Npn838Rn89PZtfByrpclA/TgKcrYtUZfYnV4tvXzbGprO6YHjVKp1D6vY93yQhG2d9YG
         8nj/7OLZTZdhWUdYzg+veL58fsqgEYjs73ccGYq910Ld1Y7mrQzJMzbi4hp86xPjW3xx
         aF4HNn5d5n3JRcIXlI9l4BWVOfM+ZAgf4RRaot/E5Mk397vYuZTM5kTOqaiFJ5J7sGEt
         59rR22RCuT0BPVHOBiNi0/kMr4Xs8njJ8iR+WRLpn5lzFnjMiUqvTmy1hXXFWUBH8c4d
         Z6mQ==
X-Forwarded-Encrypted: i=1; AL+hErFRgUrWZpH2+McmzaKfBqCPD/Utx9CQrBQwvMWk2FBUSlKQwP9vRyMkDdQkiF2VtoIhOQBHzJIHDSEQWRA3RsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5lq2Xd4w00Jlqf2ah5qOFzgN5mHuKpmc7/9fuwfMzxTQaariR
	/Wxeu7pNrWM/xeIK0umTkbtL8lLwEhkyyt20WQw35vyAflW2aZjdhXlRWv8BMkD4rWM7SNa29J/
	6qd9tM3bWl6wvh4aGhdfLEFD8ZWRuml7/MSE8aSbDT2iP5MMS/viCRNuVB1FGew8b/NdjlA==
X-Gm-Gg: AZFdTZd/PfiKOT0d3Irw1nT53luXnOr4NawgbN6iSYyM2xr65HHaKdcYBooUjFJXbM1
	xhgYEM2Yq6ghMFzKHAr0gK0uz5rMSqHsvyZng+/QzasIVbXrGSOIP1GNSBUknhRgh3H7Q4fTe1F
	SRDgvnCErQyYgh+ceBMDjPB9ip78aa+jRRICFPJy3kjToGRNgsEsni7QojMyL/YCiiAsCOzXo4f
	V0z2Ogz0SHq+OIx64OnGuQqQgchSLVkEP88YEIah4mKz65VwMV1f7IW4Lh7uV0WGIVyqKeAcMI6
	CIYwL7zly5cYdb6KO05GSN1WQ3DASa/ljdF3xTaZKtDyu8Y6Hg5G3l4xSQd22ihESn8KplgzJ1F
	A/opmwFAe0J4yUB5NHRbkCkeuXjxVDW2+8L3Bj3ESuK2rvAFqziIJpeBHYkTL03c6TXonPANMwX
	3WKM9a5PPmJXBPp3VeBztrT3z3zo9KYRJ0ubNQYJ0wxkPtgjhpI5oigww=
X-Received: by 2002:a05:600c:3f14:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bda312216emr16298125e9.4.1797532664651;
        Thu, 17 Dec 2026 10:37:44 -0800 (PST)
X-Received: by 2002:a05:600c:3f14:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bda312216emr16297685e9.4.1797532664264;
        Thu, 17 Dec 2026 10:37:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm253094315e9.1.2026.12.17.10.37.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:37:43 -0800 (PST)
Message-ID: <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
Date: Thu, 17 Dec 2026 19:37:42 +0100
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
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Luiz,

On 12/16/26 03:31, Zijun Hu wrote:
> Broken HFP over HCI data path is also reported for the Intel btusb
> controller 8087:0a2a
> 
> Core spec requires [Input|Output]_Transport_Unit_Size of
> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> but this controller rejects 0 with "Invalid HCI Command Parameters".
> 
> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> controller.
> 
> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: Kiran K <kiran.k@intel.com>
> Reported-by: Adam Reeve <adreeve@gmail.com>
> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
right now, do you have any objections if we pick the fix directly in the net tree,
with your ack?

Thanks,

Paolo
