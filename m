Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679669;
	b=XYl4Diu1gDoucc5Eg2w3w3DoUXZa16BIQdJvRnnjtjXSNxwSFrB9I4ASLwEntvCuegvb
	 0OItO75WDafs7TKgPQK9nItQa5fZwUJLPA8QPwkJdcZjrps9tuDy8uAXLQ2UGPO0+9WlK
	 nZRkc6nZme/ATNp4xukQN0qQtYQtnltTkDq1vSxtHEe2/ERG4XRT444mdpoeE6/A53zb4
	 RuhKbZGLQ7mlm+SJQWCnxz5IAork1eeU9TSl7eoHaFK550mecLl+HPmh4FQnv8BkhwE9p
	 UAABOCSOvQPB+TBu2gTofh+JK89LOhM/wFDwCC87vWmZO5TZRj9/riYS/mrnwayY0Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679669;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EH7QFH29H2rhFqltsoUBKrhJxOVsvJKj49GRvlMdOtE=;
	b=JgQZC7O4dF3rRJwyEtBKvYS6G1tk2K2e4ll16lMlGJ/QwgWOuWDLBdG5YXVbnzFyzVK5
	 uMkCvbdyIQjeGAF/Og1m5QJAb9JOWHgWafzMEeg7js+wW7EXIGxvm2EpxSfuT1AFOX0AU
	 1BTvwK0n2s9Vw9UCbXT71/FOVbhFG4wEuOKIF2lm5lGRxYmdQZy5Nmr9Bme/VBguqRs5G
	 ZSpN+RfO6trLBLBGQ6CF+Pxy1jI1bA2SLmBPh67FobMve7PPQKzrbXMw7nh6i8Um12otT
	 ntl0hrqSL+KgzjUyH7zENKiQMkOUFY36idRrBZoJpROBgiPsLR2zVRkwsuQV2M2+HHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixjMvalm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3716D606A31D;
	Mon,  7 Dec 2026 21:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixjMvalm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261A41F0093B;
	Mon,  7 Dec 2026 21:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679669;
	bh=EH7QFH29H2rhFqltsoUBKrhJxOVsvJKj49GRvlMdOtE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ixjMvalmAQ21OyzWVZRpMXu0m3XqWrmgXAs4Mgs/KWx7DOjmemQrmbFc49+AJ7hgE
	 1XFgapYrybW8qIu7lGv/KnOAbGwBgD8CNgujGdh/6Rma0mvAH6dVjYFuqREJ4Y/Yvq
	 rJ6XO4oa9RhqnBJ8dye5s5YVSD7YFFnsgA+C+imBlfLCmtPUnf2qs6mR6BxMsa8YXT
	 d3iZboPqowGqI7+7wk2xg3dLhewUThTJLmT4uqVdN1WPqefLRV5nEFGrNILRmwweJ3
	 /4iBvV3/RwTvTS/zrfL1qnTlKvL+ls2MyRnDQGVC+zLUGPHJwgx4U855Utn87KT/fz
	 hWjYQSUHOLGEQ==
Date: Mon, 7 Dec 2026 14:41:04 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Kiran K <kiran.k@intel.com>,
	"open list:CLANG/LLVM BUILD SUPPORT:Keyword:b(?i:clang|llvm)b" <llvm@lists.linux.dev>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: fix context analysis error in
 YoYo config sets
Message-ID: <20261207214104.GA895469@ax162>
References: <20261126000439.318058-1-rosenp@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126000439.318058-1-rosenp@gmail.com>

On Wed, Nov 25, 2026 at 04:04:39PM -0800, Rosen Penev wrote:
> btintel_pcie_apply_yoyo_config_sets() takes mac_access_lock only for
> PERIPH_MAC and DEVICE_MEM config sets, writes the pairs, and later drops
> the lock under a second, identical type check. Clang's context analysis
> cannot correlate the two conditions, so with CONTEXT_ANALYSIS enabled for
> drivers/bluetooth the build fails:
> 
>   drivers/bluetooth/btintel_pcie.c:1052:12: error: mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis]
>   drivers/bluetooth/btintel_pcie.c:1110:4: error: releasing mutex 'data->mac_access_lock' that was not held [-Werror,-Wthread-safety-analysis]
> 
> Move the pair-writing loop into a helper and take and release the lock
> within a single switch case for the indirect config set types. No
> functional change.
> 
> Fixes: 5bf3a9b6b720 ("Bluetooth: btintel_pcie: Serialize MAC access requests")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Tested-by: Nathan Chancellor <nathan@kernel.org> # build

I am still seeing this error in -next, it would be great if this patch
could be picked up quickly.

-- 
Cheers,
Nathan
