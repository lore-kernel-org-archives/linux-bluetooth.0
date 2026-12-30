Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664133;
	b=dFmfF44ROB5Jwq70yYYo3Ux4bAcTXzHBZ1B9hnUTq1RccB81q9d6nPDoNeE36Vv6b7Hh
	 67GYCOWZwy+jBCZpfZT3tItNGtQAqVQjYc45TCTtFxBXIuUhK6PRwgRhm8Ip2IXSlwxSE
	 JP0x8lwvK+xKi6i+iyC8QCn6U2bRXmfoFr4mvyvSjZPf1F4rOqMNfV3EDsKlbj2Ewyxfj
	 p4QRuRQ0chG7jWM3d4LtHQIDsEydRfwtTzkjQKjufHzNNYAOpPXgm42plH3Bwl8nhyMLj
	 8otX4IYlTmDml1jrb37FAZ9ICMabCrtruS9/OEvXTv76X8HHkLVxUk+lNtgiTASjXlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=v5uUYxoWOJeMK/rnAELQ5+QGmlKNUUyCoUabvdwd90E=;
	b=bnW3DbULFkmvJTHqLAu1MK9l2jCQLJtlC7gKKXvuihyzWZqWsRIqE7Fg9xIG6+tNhm5n
	 aZzeLiBV5bmm5SD8H3jI32VgZjRqHhniT2Oc8aN2PSiB26uPs/SSp674SzoOCxrBp2IYI
	 MVX7BDJ7DV6SOGv/cqNRPlLqiAmyLWyw0PO9ifxVO+AnLJa7T7bJud00oTOHSpbPimL52
	 k/9KTU5OySgqUtdBlp6s7+Wi1DKTRq6ZqEGEn3WyvIHJXNbe7/DRYC+yW9CjoTzUtuNQ+
	 b/hy2hmC+OKlLDxdShGplC1ZQ33zolV1CXrJF6aBlApH6hpyT0IzwdtDYWAKmT769tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crPxyObe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CED606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 20:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crPxyObe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso16609263eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798664132; x=1799268932; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v5uUYxoWOJeMK/rnAELQ5+QGmlKNUUyCoUabvdwd90E=;
        b=crPxyObeU7Wxgklc0D8fQoek1kXU8iAIjvT3QSkqUxTI5Fx71oSm3Xe3M2XJ9+k5+y
         UhiMvGgKvTCwWPZmmTNja6cOK3bLqzv3e1Nk3mWV7aXV22SuDYubK42RRAjMZIyFJUUJ
         7ujAg7MWuR3x8mpwXHptG+Latzz0Xn4RMT3wJcMLndsr4GiRXioB+5BszZ6wy2nxML3I
         6AIVphwxoa4iX3OZevH5BEXuCZStGjyySm1t+qLaLx1StLcL+riaxBFZU2B1B6bfC/HZ
         RvgHkz7Sq4zWrn5vP484sxqEC4rGMss8MjmtkfzShKtQicO3KXiCYqLSanoffHFNWXYT
         loZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664132; x=1799268932;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5uUYxoWOJeMK/rnAELQ5+QGmlKNUUyCoUabvdwd90E=;
        b=Yu0q1Fg/E6Qu9mGuXqeuJMn92p5gkBgWKtNlOKYUYTWKX9z2AGFYw+Z4Oqji5UNaph
         ZwKUyneNQwtSGBUVoBcr6inDGCXAUoA5gMfgD7aJFY9/wIgn7G7yVONgk7W8zU3YNYoV
         lFS34SX+xWbIrLIEqI7xb0aOWEk5sRzgiXIyTIB5D0TwS30SfhtTjXsAIKknS6Pf06Wc
         tvkLzdN5X4gtrGKOokFgNpsnyQtBbeC318+zrsTsn4yktH17n+k1Bas0a6azNzBTtp1r
         +Xwvxja+VUIiP7n0UOQEm6jHXy1xgu57sTxE6SClbufpqFl7KwVSp7ylM0kqdRrHiJLv
         zetg==
X-Gm-Message-State: AB4q+uHyc0B7kIn8LcNQoiNgg/P7zi4/vG78yWUW84L8WCFLcvOGIwZD
	f4TR/gVRV0V38neLhmXPHs+EVctmBp0s3TpLzJ1tjsK7OuF94BYyTeH60KcEAQ==
X-Gm-Gg: AZFdTZehWyp27TO3fwbC+u4ELtiRN2JphQUiNX9WW5nYcDGt/UACI8bQ0mzPyZHlIwU
	yV8DXfT7kAc+SJe1nwvEHETCEWBjDrZP0Z/ptdt2etEui0PgxSYpX2VTPFRBdvWjaJs13v07Qli
	OUAdm9bcRn0hhfS64FK6w6f4t87huZ7FvHQ8MawXj6lMhfC38DLb61bTq5LT6Pl3aCFN2L6Vwwu
	iAimSbyLtpgA+1t+WW+UDNHvfZUncohjkWGtDxJhrF/D5tyTaflNLzVqYUWkTnLeAVrwhzHfmtn
	V0fXLT9CN1JJziVQlXfZbw5/Eks+eWX41zn6IPNvIHvg8Iy94TXqBB7AJYkShyjeFpP+EPa5pKE
	E4tNtfOgHiOZ5s29SselGUTdZl6MjUYz8fObF21sASiLGvQZlrkPU3romlUnsa8AMZSQEP0y/TC
	6moHUgqG2t5OSYQvKzI5yU3IIt/RN/shuHQZy/2zAWjqa5J5rotNZ0En6ZVJkjicfbyV/SKSBZq
	WkaTqsMX6bU1XB0kSIlz40a74iEfAeVfmMv9SQX6daMt/TtSDIYQyWuyCnKOGCIXan2s9+05t8x
	uRs6amOhdQ==
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38b182d1f1amr44588195eec.5.1798664132302;
        Wed, 30 Dec 2026 12:55:32 -0800 (PST)
Received: from [172.17.0.2] ([52.159.244.74])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm129697338eec.24.2026.12.30.12.55.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:55:31 -0800 (PST)
Message-ID: <6b356fc3.4e338e4d.35c78d.9893@mx.google.com>
Date: Wed, 30 Dec 2026 12:55:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1295225586305368185=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, mengslwyts@gmail.com
Subject: RE: mpris-proxy: Handle termination signals in the main loop
In-Reply-To: <CAGutVTOnV8nOu=5We_K42fEER=2FXCrHEwpr67Vmjb5-=NKxog@mail.gmail.com>
References: <CAGutVTOnV8nOu=5We_K42fEER=2FXCrHEwpr67Vmjb5-=NKxog@mail.gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1295225586305368185==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch fragment without header at line 6: @@ -2950,9 +2951,10 @@ static void obex_property_changed(GDBusProxy
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============1295225586305368185==--
