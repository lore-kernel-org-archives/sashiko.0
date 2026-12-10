Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866177;
	b=Zn62mLyc4hXfJWb2IG+gyw2TlvWQfKQU5vMxhz8DDwxiMXKhgRH7gdO4NTGCVRF9eBKm
	 GdDII1HtDKkP4oiy8y0Qd54gJ4mSqpzgoRt8es4QJsS42L6sL+6dOxJskARlmd7KpBHEQ
	 ijyqCeqn8Xc/Zos9cc77Ws6I99xIRTaLUFfYpB5Gcrh3gJ07zk85/MO3f7a2ZU61Kgb/y
	 OAh0/YQY1mEerA4viLxnT9pjzcEF+9FtnB1jJk+urZgk2XkQsPHRF5vxsVNyjNiNgf5oP
	 bnhgVwhLlKYCEjYvrQ1iVMuJagdhCzp623MTGeqn4EtK8Pwco79i7u3hqzLhRWcbeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=s43/YD+hStqz72tN72KT5dkYiUw+/rzBf3/KYaX4YtU=;
	b=EBtQq/DiCyGt8ALZGReNdwvV23IACpzUnnQR5nQOArlag0oAHDVGmEinSH9IB9kGwRHQ
	 2Y/IuGNcpbRZgV21aZlauS0CYYAjqTvPsQHDYTOChohMcyUQ5oL/Am5R1Js42bFEg3c+T
	 78rHxz1Vqxhz4Yl7oqCjPEC6DUDe1SEv/zutJbu6mmj3GUpdjz/byYkDxluMoWtqVYuEi
	 MPa7j7wvtK9uckVO2LdzuZ8vcDBvWKwhT3VRej3Qwin5oW+CS3s0INzTcZYsQMB7kzVLw
	 /zsWX0ciDXsmXXFIdpceoSqH9rxue8+21zihJBZxAjC0qd45DFG6EB8ZhCC0j2lNlqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csH6RYkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A06D606A31D
	for <sashiko@lists.linux.dev>; Thu, 10 Dec 2026 01:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csH6RYkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BAF11F00936;
	Thu, 10 Dec 2026 01:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866177;
	bh=s43/YD+hStqz72tN72KT5dkYiUw+/rzBf3/KYaX4YtU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=csH6RYkThZG1g47DUNEdRRuFQK9yujqHGBcIHHMxvVkQJbmSGrbbOD6WjIATFDlcR
	 uiOn/1B497n1YwQSKylkxQa7u+QT+7TBsljIrL5sbgtYq17rZjzW2T/o2OBsfBHouX
	 8dNxAMKzjK18gv8i1eTWNZX6rpRh+q2HUDiM32mbb2qaH1ewmHO1CDqCbLXeHWHtgz
	 O/94gNSm2+EYlXOREj8M926LD7IweCIpmTy0wSYhQ0qMyEGy8JVd0yye5uZOXAi4OV
	 Lomrk9APRYgt/kvdy00BgdSv5nvinvXp56E11hD41AFhUmg8+Gz1/tWnCSAlSwOYce
	 TnmoLcxDHt+Ag==
From: Roman Gushchin <roman@kernel.org>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: sashiko@lists.linux.dev,  Roman Gushchin <roman.gushchin@linux.dev>,
  Mark Fasheh <mark@fasheh.com>,  Joel Becker <jlbec@evilplan.org>,  Heming
 Zhao <heming.zhao@suse.com>
Subject: Re: [PATCH] email: update policy for the ocfs2 subsystem
In-Reply-To: <ff2fbf42-1423-45d1-bb0c-5459e80aa4fd@linux.alibaba.com> (Joseph
	Qi's message of "Tue, 8 Dec 2026 20:20:31 +0800")
References: <20260901022002.543485-1-joseph.qi@linux.alibaba.com>
	<ff2fbf42-1423-45d1-bb0c-5459e80aa4fd@linux.alibaba.com>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 10 Dec 2026 01:29:36 +0000
Message-ID: <7ia4ecbpc48v.fsf@castle.c.googlers.com>
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Joseph Qi <joseph.qi@linux.alibaba.com> writes:

Merged https://github.com/sashiko-dev/sashiko/pull/1025 ,
will roll it out in a day or two.

Thanks,
Roman

> Gentle ping...
>
> On 9/1/26 10:20 AM, Joseph Qi wrote:
>> Cc review comments to ocfs2-devel list as well.
>> 
>> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
>> ---
>>  sashiko.dev/email_policy.toml | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>> 
>> diff --git a/sashiko.dev/email_policy.toml b/sashiko.dev/email_policy.toml
>> index e6e4fb5..5b68eb1 100644
>> --- a/sashiko.dev/email_policy.toml
>> +++ b/sashiko.dev/email_policy.toml
>> @@ -320,7 +320,8 @@ reply_to_author = true
>>  send_positive_review = true
>>  cc = ["Mark Fasheh <mark@fasheh.com>",
>>        "Joel Becker <jlbec@evilplan.org>",
>> -      "Joseph Qi <joseph.qi@linux.alibaba.com>"]
>> +      "Joseph Qi <joseph.qi@linux.alibaba.com>",
>> +      "ocfs2-devel@lists.linux.dev"]
>>  
>>  [subsystems.linux-serial]
>>  lists = ["linux-serial@vger.kernel.org"]
