Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196635;
	b=d4+2hw6YwE+adLzCSKMEdTR0/7eB1zbFKW68TRwJ8lp1KXhWheN/fC7kiCfQwiKQFWww
	 /HnMNA6E4qLmGviN5Y/f6eOEs6vcWfwQYPH+RjhDWx1NzP4iXylW/ijf7Q+5oFSGrMZD6
	 RRm4f04JC6xWtUrazLTcPIlwzmNfq++yc1Ics3wH6uGil9XHA8n7YMzFopkC7Ka/WlSYK
	 i8MORizO2WqKCWzOM5SjdeSaNFm/8xKiG9wJ/wKHfGwdIrnzAe7kdLaJMpmJ096BNQJXP
	 AP4TELffcOiKJ4qXX6sre2UCKGEmW40xWDC/dLLFfwKZXzB6jOwwdi/XQkWdTx/Z8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196635;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qUz5AnaB8Y0dr6kYNN3ujCq8G+SMP/Qc3LBEqDhLO1E=;
	b=Lf3hmkhYDJ/rqxvHy1C1MN+re3o30zlRzsKfGIcWwMZwOtOjc6I6aoFcOkvVgwGCabzG
	 abdIHM7jAgrEy59+Pq7qUBBie/HQ064jWfNrYxXCEmni5VcpDe2+Cf0eiPimUq1a/tNoB
	 QUFICcr4neKcvgNl/LxDv3Ndku8th1bRNV3d+m88c1uZK4Ht6sX10OfYvAqk5iz/pjZ/E
	 Q/ll1IRcuwk6cB7W1F/0/7D1e248M6RkCWQmZb8gnQqnsJMa5CLjqgCr8eY5adcVJydrV
	 cDKUEC4iCrhjz9smqxNBWA/NMZk9+Oc+S312MWF2lEx35aczkXEAzrD5Dvq5YuQo7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNwp4H9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6180A606A31D;
	Sun, 13 Dec 2026 21:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNwp4H9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E66E1F01562;
	Sun, 13 Dec 2026 21:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797196635;
	bh=qUz5AnaB8Y0dr6kYNN3ujCq8G+SMP/Qc3LBEqDhLO1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XNwp4H9YYaDuRhU8l4ePUFRxv5qFJPYBdzWXVltEUxkxdKzbHbTSap1BaYVwpAMxd
	 5IBXoNW+6AwasbcN8BWqIM2uL/jWKXpPUj58bJo0tEhxXARhsqsoHpEw/0oQwOdm6Y
	 vwJdNqyzJtanZf0NtlLDpz6Nu0kdo+et1CEAlWrQNDfB+kSQhFkW31hWygF5XqbFI8
	 Fol6ugd4elfnQlbBu4/EyhIIgX55s/y+dpAtIp1kikird6I7eyrkjul3IqTydoaakc
	 YRr3XeOmkRn83CC3Mrwz6M0pSRg+DahiXp8cya9dM1pkwtNLL/4pnFhJekrPuSkYT8
	 WPtxQ8RSH0J/A==
Date: Sun, 13 Dec 2026 14:17:10 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Rosen Penev <rosenp@gmail.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Kiran K <kiran.k@intel.com>,
	"open list:CLANG/LLVM BUILD SUPPORT:Keyword:b(?i:clang|llvm)b" <llvm@lists.linux.dev>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: fix context analysis error in
 YoYo config sets
Message-ID: <20261213211710.GA3792926@ax162>
References: <20261126000439.318058-1-rosenp@gmail.com>
 <20261207214104.GA895469@ax162>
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
In-Reply-To: <20261207214104.GA895469@ax162>

On Mon, Dec 07, 2026 at 02:41:04PM -0700, Nathan Chancellor wrote:
> On Wed, Nov 25, 2026 at 04:04:39PM -0800, Rosen Penev wrote:
> > btintel_pcie_apply_yoyo_config_sets() takes mac_access_lock only for
> > PERIPH_MAC and DEVICE_MEM config sets, writes the pairs, and later drops
> > the lock under a second, identical type check. Clang's context analysis
> > cannot correlate the two conditions, so with CONTEXT_ANALYSIS enabled for
> > drivers/bluetooth the build fails:
> > 
> >   drivers/bluetooth/btintel_pcie.c:1052:12: error: mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis]
> >   drivers/bluetooth/btintel_pcie.c:1110:4: error: releasing mutex 'data->mac_access_lock' that was not held [-Werror,-Wthread-safety-analysis]
> > 
> > Move the pair-writing loop into a helper and take and release the lock
> > within a single switch case for the indirect config set types. No
> > functional change.
> > 
> > Fixes: 5bf3a9b6b720 ("Bluetooth: btintel_pcie: Serialize MAC access requests")
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> 
> Tested-by: Nathan Chancellor <nathan@kernel.org> # build
> 
> I am still seeing this error in -next, it would be great if this patch
> could be picked up quickly.

I am still seeing the build error addressed by this patch in
next-20261211, which continues to break our builds:

  https://github.com/ClangBuiltLinux/continuous-integration2/actions/runs/48957018095
  https://github.com/ClangBuiltLinux/continuous-integration2/actions/runs/48955739454

Can this patch please be reviewed and/or accepted so that this warning
can be cleared up? Bluetooth opted into context analysis, so it should
be addressing issues that come about from it quickly. This issue has
been present for almost three weeks now, as it was initially reported by
the kbuild test robot back on November 23:

  https://lore.kernel.org/20261124043547.lzdrjg8w-lkp@intel.com/

I pinged that issue on November 24:

  https://lore.kernel.org/20261124224202.GA3166904@ax162/

Rosen sent this on November 25.

-- 
Cheers,
Nathan
