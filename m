Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=20.13.235.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467331;
	b=OaVRr3Mjh98As1ou1muZpQV6NA7Ng/NnzI30LFqf5VOVvlxXDhv7Go+n+1H9LxYMpQyk
	 Eg7D6F67j94RXvvz9Xdx1/Dkkax8BA08/RVTdtMIxlXqyYA2lTFkFqBWubQB+jmpWWt7k
	 Xm9/6Uo9HDeQaTXQOvE5N4UhoXkREDTF5cKuYxK+/x0VYdC84JcQl4geNHt4GRrlnioaG
	 up+nCWK4fuUna9pH1De+46k7lEpLww1CFKeoitMvWgRuFhGPBL6mTwabCq6oTqd1FqPb7
	 aOXdrHeJKjCDa2d1KGYawjCV2LG0qgbXRxm8dhQhcjkvVP8Y6MMSIU86WKpC+9gMMwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467331;
	h=DMARC-Filter:MIME-Version:Subject:References:Content-Language:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Bar:X-Rspamd-Report:
	 X-Rspamd-Score:X-Rspamd-Action:To:Cc:Received:Message-ID:Date:From:
	 DKIM-Signature;
	bh=JKwQuu3oT8R/YGnn3uPH4TmSK44iUehRn+gV9E8Ljsw=;
	b=mtw4bbPuS7ENhH2zuY4jXOf/xBRY3UP7bctJe+4KLDM54qZlhRVinw2+wWI91EVs9Rji
	 ppGZ0OWD7AISQ1diyE9Kql7thMManNLAaRiQW7bCTM8wVjlxL1wI7qztal86YjMM9KQCy
	 KDCkspA41XZr3RlsvQIKUAW5IUMH0ntTwUEhy63Q6KfHuo7zQp8kxDYbebecFRXFGyijT
	 T1StT1QB1K3yzBML7Bz0AHzwRty0oGycxf2CTPyn1p+ewXF2DTloybxqszfek6VrIdppR
	 SvQkT48bymA4yvopctGxhtivu7CVdvEYuBnpmy4L9pVX3Zwxu4tbYOa7qTjOOOcghkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duck.com;
	spf=pass smtp.mailfrom=duck.com;
	dkim=pass header.d=duck.com header.i=@duck.com header.a=rsa-sha256 header.s=postal-KpyQVw header.b=DUwLV5un;
	arc=none smtp.remote-ip=20.13.235.195
Received: from smtpa-outbound6.duck.com (smtpa-outbound6.duck.com [20.13.235.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1E0606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 14:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=duck.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duck.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duck.com header.i=@duck.com header.a=rsa-sha256 header.s=postal-KpyQVw header.b=DUwLV5un
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] Bluetooth: hci_sync: Fix LE link drop when remote
 features are slow
References: <20261224091129.416082-1-danishkhateeb03@gmail.com>
 <698A0CA8-7D5E-46CF-AD73-B2320DE776E2.1@smtp-inbound1.duck.com>
Content-Language: en-US
Content-Type: text/plain;
	charset=UTF-8;
	format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Bar: /
X-Rspamd-Report: FROM_DN_EQ_ADDR(1) DMARC_POLICY_ALLOW(-0.5) R_DKIM_ALLOW(-0.1) MIME_GOOD(-0.1) R_SPF_ALLOW(-0.2) R_DKIM_ALIGNED(-0.1)
X-Rspamd-Score: 0
X-Rspamd-Action: no action
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Received: by smtp-inbound1.duck.com; Mon, 28 Dec 2026 09:15:23 -0500
Message-ID: <149BA766-98BA-42E5-BB95-9F99BF8679D2.1@smtp-inbound1.duck.com>
Date: Mon, 28 Dec 2026 09:15:23 -0500
From: jabla3000@duck.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duck.com; h=From:
 Date: Message-ID: Cc: To: Content-Transfer-Encoding: Content-Type:
 Content-Language: References: Subject: MIME-Version; q=dns/txt;
 s=postal-KpyQVw; t=1798467323;
 bh=JKwQuu3oT8R/YGnn3uPH4TmSK44iUehRn+gV9E8Ljsw=;
 b=DUwLV5unPznzd1VO8M+DsI0IF0a9Pjrkpapo7sOXvq40tQpvVEVdwWs+tse3SxZsTN8Yr3Cp+
 ec4dHKKL5SZG3IqogBGiP+OxVLwbFU1ixL3WhMw7CHaqdq3Yapeu+bRmOSaRISl+zEgFUviIyjO
 TWwZ6b6eLCdsu2izAD7sabc=

Danish Khateeb wrote:
> Not tested on real hardware. jabla, could you try it with your mouse?

Hi Danish,

thanks for picking this up. I have not tried it with the mouse yet, but I
found another case. The wait matches the event by subevent, not by handle.
If two links come up together, the late answer of the first one ends the
wait of the second one. The second link is still in BT_CONFIG and gets
dropped. I can reproduce this in l2cap-tester with your patch applied.

> A Disconnect sent before that still ends the link at once, but the host
> waits up to 2 s for it.

It can also go the other way: the late features event ends that wait too
early. That is the #3068 case from my report.

Both come from waiting for the event at all. Changing that would be a
bigger fix, so your patch still makes sense to me as a small one for
stable.
