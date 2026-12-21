Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882553;
	b=PSH4qT+H1U0IhoUiiC1Tjx8UJ3viyJqYUSZEoGPrmbj0Lcyy2R8K4J5DBrzU6W8wqX53
	 SnayMovXOZ4ygXu3WU1+zuawX8trYsnbz7ugjXgwkFN08uNpZfZM7RiepuWbSsAm21iuU
	 il4vVbO1eGKRiZc6EVb+rmj6juEMQXIAB0PKNj4jqhQCgtZq2flSEHrC5Z3Kqv2jiBpL7
	 jxd0c0ijIJUveyd/T9cBgxbAB63mi5c2kZtyRvTpmqqzecO/PqJa2Y7RCGwt/qCXc+ML4
	 f63aMo2MOZyU9wrKknQCW8UvDOMltik6NqatubW8X82fwQgjgt0HI7R13kvF/qMXMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882553;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TwCF7c1lJlmMfG+UVyhPfJlt6QlNPhpnhbFNH10Rwpk=;
	b=sRUyQf9s+vIZBP98jApo/KW+V905mp0c3QYPZWC0f4BwrHKeEtwVWdmoRZ46EWdptOfr
	 fIg08W9nsBtdo6iHURks3uhqCiRIGnvXwkAWmMBt9UzNKm+nercurEpUPx+rW5FSGCGb4
	 GK0OA5ot2c4LQsT5LCuyY8T8C4KvlfWjv6yv3CCQr9ydUTbdA1FoDqWpnD2I4oXd7C3tq
	 N6a6u35eYhT4+Pspwo2U8wkZYUGCyxCyvu/Gt76j/RjCRiDclmmMEafxejZYaUbJUZt1b
	 8b/Qz2sWyq7zrAIUtKLFzUam8Mn/Yb1TkMi/D36+4x+9LxAvQPUNuU2/FUpAvk3EQXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNt84CMh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B8D606A31A;
	Mon, 21 Dec 2026 19:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNt84CMh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720081F000D9;
	Mon, 21 Dec 2026 19:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882553;
	bh=TwCF7c1lJlmMfG+UVyhPfJlt6QlNPhpnhbFNH10Rwpk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cNt84CMhmkOgSuwjCx+II/Gyvsl0Q5n/0v6EwEke1hJM1y2Qb4ZSBqe5tNu2B/gFb
	 WA4cIJRLLIQaxQyS18mkds++JIhBBwsPgQA4iDhJmUWMRoHKGEubmVyjuuyALle6Id
	 AFYa8CvNC4rQJUd27oJTZziTbkpkdxqEDZaKmOrd4481rh90FEZ4cfBNA6Ypd/eNg+
	 6BxFJll35WAmJywkdh1da+pAvN3boEX+TKMbe8/18NLiSlaxkE12K2ZsAyQY8DlT3q
	 2MBxOaE7AROECqVUTmIBgB917/8zGMoxi5cxgn545dxrtn0khzfC6oZKBdc3dpzJPA
	 iQkc2wiXH20PA==
Date: Mon, 21 Dec 2026 11:49:12 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: torvalds@linux-foundation.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Subject: Re: [GIT PULL] Networking for v7.5
Message-ID: <20261221114912.0eb5b8db@kernel.org>
In-Reply-To: <20261221185453.GA3464525@ax162>
References: <20261220222308.3384451-1-kuba@kernel.org>
	<20261221185453.GA3464525@ax162>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 11:54:53 -0700 Nathan Chancellor wrote:
> > Kiran K (13):
> >       Bluetooth: btintel_pcie: Serialize MAC access requests  
> 
> This patch has been breaking context analysis (i.e., clang-23+) builds
> for almost a month now, it is still broken at the HEAD of this pull
> request:
> [snip]

Ugh, yes. Sneaked in while I was out. It's a false positive so didn't
consider it a blocker given clang23 itself is fairly fresh.

> A fix has been sitting on the mailing list for some time but it has not
> been picked up (and there has been no response to my pings):
> 
>   https://lore.kernel.org/20261126000439.318058-1-rosenp@gmail.com/
>   https://lore.kernel.org/20261213211710.GA3792926@ax162/
> 
> Can it be applied directly to net so that this gets cleared up in a
> future update (or addressed in some other way)?

Linus, if you care would you be willing to take the "fix" directly?
Or feel free to slop code your own fix (pretty sure the posted 
patch is pure slop given the author).
